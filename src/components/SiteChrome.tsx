"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";

const links = [
  ["/", "Inicio"],
  ["/torneos", "Torneos"],
  ["/ranking", "Ranking"],
  ["/tienda", "Tienda"],
  ["/cuenta", "Cuenta"],
];

export function SiteChrome({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const featured = "/torneos/copa-de-campeones-fnph-2026";
  const mobile = [
    ["/", "Inicio"],
    [`${featured}/calendario`, "Calendario"],
    [`${featured}/grupos`, "Grupos"],
    ["/tienda", "Tienda"],
    ["/mi-perfil", "Perfil"],
  ];
  return (
    <>
      <header className="site-header">
        <div className="wrap header-row">
          <Link href="/" className="brand">
            <span className="brand-mark">FN</span>
            <span>
              <strong>FNPH</strong>
              <small>Velamos por el bien del deporte</small>
            </span>
          </Link>
          <nav className="nav-desktop">
            {links.map(([href, label]) => (
              <Link key={href} href={href} className={pathname === href ? "active" : ""}>
                {label}
              </Link>
            ))}
            <Link href="/club">Club</Link>
            <Link href="/admin">Admin</Link>
          </nav>
        </div>
      </header>
      {children}
      <footer className="footer">
        <div className="wrap">Federación Nacional de Pádel Honduras · @federacionnacionaldepadel</div>
      </footer>
      <nav className="bottom-nav">
        {mobile.map(([href, label]) => (
          <Link key={href} href={href} className={pathname === href ? "active" : ""}>
            {label}
          </Link>
        ))}
      </nav>
    </>
  );
}
