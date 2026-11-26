<!-- Intent: Reproduce the practice-project starting points used by the guides. Updated: 2026-11-26. Source commit: 8a2038dfb5ae56661c9cf0020ed9e96b01eec214. -->
# Practice projects

The Unit 2–4 guides use the following upstream projects. Clone the project you choose into this directory and check out its recorded starting revision before running the exercises.

| Project | Upstream | Starting commit |
|---|---|---|
| Inventory-Manager | [marination/Inventory-Manager](https://github.com/marination/Inventory-Manager) | `45c7226840e1c6b7d394ca239cdb6d94afedcffb` |
| issue-tracker | [OmarMashal0/issue-tracker](https://github.com/OmarMashal0/issue-tracker) | `221c4f8461735f734d0a32a7d217234a52084df9` |
| VulpesCRM | [pcanadas/VulpesCRM](https://github.com/pcanadas/VulpesCRM) | `aeeb91ae6261a2a194a8615a0f1cd7a5575b1c86` |
| Python-Flask-Sqlite-RestApi-WebApp | [uysalemre/Python-Flask-Sqlite-RestApi-WebApp](https://github.com/uysalemre/Python-Flask-Sqlite-RestApi-WebApp) | `b68efbe531335563ed3db3dc6606ff7b17f118bf` |
| student-management-using-django | [jobic10/student-management-using-django](https://github.com/jobic10/student-management-using-django) | `066dcaeffc52fe52e9279d93e2a00c15909544ae` |

For example, from the course repository root:

```sh
git clone https://github.com/marination/Inventory-Manager.git Projects/Inventory-Manager
git -C Projects/Inventory-Manager checkout --detach 45c7226840e1c6b7d394ca239cdb6d94afedcffb
```

Then use the corresponding project package under `Unit2_guides/Inventory-Manager_u2/`, `Unit3_guides/Inventory-Manager_u3/`, or `Unit4_guides/Inventory-Manager_u4/`.

These are historical teaching baselines. Follow the selected guide's setup and scope requirements. Preserve the starting state and record environment changes so baseline/final comparisons remain interpretable. Each upstream project retains its own authorship and license terms.

The [Unit 2 guide generation specification](UNIT2_GUIDE_GENERATION_SPEC.md) explains how the project-specific teaching guides were constructed.
