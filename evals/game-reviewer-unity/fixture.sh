#!/bin/bash
set -e
cat > Enemy.cs <<'END_OF_FILE'
using UnityEngine;

public class Enemy : MonoBehaviour
{
    public float speed = 0.05f;

    void OnEnable()
    {
        GameEvents.RoundEnded += Hide;
    }

    void Update()
    {
        var player = GameObject.Find("Player");
        transform.position = Vector3.MoveTowards(transform.position, player.transform.position, speed);
    }

    void Hide()
    {
        gameObject.SetActive(false);
    }
}
END_OF_FILE
