import { mockUser, UserAvatar } from '@/entities/user';

import style from './Header.module.scss';

export default function Header() {
    return (
        <header className={style['header']}>
            <div className={style['header-bar']}>
                <nav aria-label="Основная навигация">
                    <ul className={style['nav-list']}>
                        <li>
                            <button
                                type="button"
                                className={style['nav-button']}
                            >
                                Организаторам
                            </button>
                        </li>
                        <li>
                            <button
                                type="button"
                                className={style['nav-button']}
                            >
                                Гостям
                            </button>
                        </li>
                        <li>
                            <button
                                type="button"
                                className={style['nav-button']}
                            >
                                Домой
                            </button>
                        </li>
                    </ul>
                </nav>

                <div className={style['auth-buttons']}>
                    <button
                        type="button"
                        className={`${style['nav-button']} ${style['nav-button-login']}`}
                    >
                        Войти
                    </button>
                    <button
                        type="button"
                        className={`${style['nav-button']} ${style['nav-button-create']}`}
                    >
                        Регистрация
                    </button>
                </div>
            </div>

            {/* TODO: по клику открывать меню профиля */}
            <button
                type="button"
                className={style['profile-button']}
                aria-label="Открыть профиль"
            >
                <UserAvatar user={mockUser} />
            </button>
        </header>
    );
}
