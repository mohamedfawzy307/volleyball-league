# -*- coding: utf-8 -*-
"""يضيف مرحلة (موسم + فرق + بطولة + مباريات) إلى data/league.json و assets/data/league.json."""
import json
import re

FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
PALETTE = [0xFFC62828, 0xFF1E3A8A, 0xFF2E7D32, 0xFFEF6C00, 0xFF6A1B9A, 0xFF00838F,
           0xFF37474F, 0xFF9E7C0C, 0xFF8E24AA, 0xFF00897B, 0xFF5D4037, 0xFF455A64]


def add_stage(feed, season_id, season_name, tournament_id, tournament_name, fmt,
              team_names, matches, note, prefix):
    """matches: [(date 'YYYY-MM-DD', time 'HH:MM', round, venue, home, away), ...]"""
    feed['seasons'] = [s for s in feed['seasons'] if s['id'] != season_id]
    feed['seasons'].append({'id': season_id, 'name': season_name, 'year': 2026})

    used = {t['id'] for t in feed['teams']}
    nums = [int(m.group(1)) for t in used for m in [re.match(r't(\d+)$', t)] if m]
    nxt = (max(nums) + 1) if nums else 1
    ids = {}
    for i, name in enumerate(team_names):
        tid = 't%02d' % (nxt + i)
        ids[name] = tid
        feed['teams'].append({'id': tid, 'name': name, 'shortName': name,
                              'color': PALETTE[i % len(PALETTE)]})

    feed['tournaments'] = [t for t in feed['tournaments'] if t['id'] != tournament_id]
    dates = sorted({m[0] for m in matches})
    feed['tournaments'].append({
        'id': tournament_id, 'seasonId': season_id, 'name': tournament_name,
        'format': fmt, 'startDate': dates[0], 'endDate': '2027-05-31',
        'teamIds': [ids[n] for n in team_names], 'note': note,
    })

    feed['matches'] = [m for m in feed['matches'] if m['seasonId'] != season_id]
    for i, (date, tm, rnd, venue, home, away) in enumerate(matches, start=1):
        feed['matches'].append({
            'id': '%s-%02d' % (prefix, i),
            'seasonId': season_id, 'tournamentId': tournament_id, 'round': rnd,
            'date': '%sT%s:00' % (date, tm), 'venue': venue,
            'home': ids[home], 'away': ids[away],
            'status': 'scheduled', 'sets': [],
        })
    return feed


def save(feed):
    for path in (FEED, ASSET):
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(feed, f, ensure_ascii=False, indent=1)
