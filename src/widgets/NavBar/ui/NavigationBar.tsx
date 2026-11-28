import style from './NavigationBar.module.scss';

export default function NavigationBar() {
    return (
        <div className={`${style['nav-bar-wrapper']}`}>
            <div className={style['nav-container']}>
                <nav>
                    <ul className={style['nav-ul']}>
                        <li>
                            <button className={style['nav-button']}>
                                Организаторам
                            </button>
                        </li>
                        <li>
                            <button className={style['nav-button']}>
                                Гостям
                            </button>
                        </li>
                        <li>
                            <button className={style['nav-button']}>
                                Домой
                            </button>
                        </li>
                    </ul>
                </nav>

                <div className={style['nav-right-btn']}>
                    {/** тут сделать иконку профиля при логине **/}
                    <button
                        className={`${style['nav-button']} ${style['nav-button-login']}`}
                    >
                        Войти
                    </button>
                    <button
                        className={`${style['nav-button']} ${style['nav-button-create']}`}
                    >
                        Регистрация
                    </button>
                </div>
            </div>

            <div className={style['avatar-wrapper']}>
                <img
                    className={style['avatar']}
                    src="/avatar.png"
                    alt="Аватар пользователя"
                />
            </div>
        </div>
    );
}
