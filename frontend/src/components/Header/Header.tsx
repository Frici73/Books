import './Header.css';
import { createSignal, createMemo, Show, For, Loading, Errored, onCleanup } from "solid-js";
import { Portal } from "@solidjs/web";

type Genre = { id: number; name: string };

export default function Header() {
    const [infoOpen, setInfoOpen] = createSignal(false);

    const onKeyDown = (e: KeyboardEvent) => {
        if (e.key === "Escape") setInfoOpen(false);
    };
    document.addEventListener("keydown", onKeyDown);
    onCleanup(() => document.removeEventListener("keydown", onKeyDown));

    async function fetchGenres(): Promise<Genre[]> {
        const response = await fetch("/search/book/:book/:genres)");
        if (!response.ok) throw new Error("Could not load genres");
        return response.json();
    }

    const genres = createMemo(() => fetchGenres());

    return (
        <>
            <header class="header">
                <div class="brand">
                    <img src="/books_icon.png" alt="Quillora logo" class="logo" />
                    <h1 class="title">Quillora</h1>
                </div>

                <button
                    type="button"
                    class="info"
                    onClick={() => setInfoOpen(true)}
                    aria-haspopup="dialog"
                    aria-expanded={infoOpen() ? "true" : "false"}
                >
                    <img src="/info.svg" alt="" class="info-icon" />
                    <p>Genre information</p>
                </button>
            </header>

            <Show when={infoOpen()}>
                <Portal>
                    <div class="modal-backdrop" onClick={() => setInfoOpen(false)}>
                        <div
                            class="modal"
                            role="dialog"
                            aria-modal="true"
                            aria-labelledby="info-title"
                            onClick={(e) => e.stopPropagation()}
                        >
                            <h2 id="info-title">Available genre choices</h2>

                            <Errored fallback={(err, reset) => (
                                <div class="genres-error">
                                    <p>{String(err())}</p>
                                    <button onClick={reset}>Try again</button>
                                </div>
                            )}>
                                <Loading fallback={<p>Loading genres…</p>}>
                                    <ul class="genres">
                                        <For each={genres()} keyed={(g) => g.id} fallback={<li>No genres found.</li>}>
                                            {(genre) => <li>{genre.name}</li>}
                                        </For>
                                    </ul>
                                </Loading>
                            </Errored>

                            <button class="modal-close" onClick={() => setInfoOpen(false)}>
                                Close
                            </button>
                        </div>
                    </div>
                </Portal>
            </Show>
        </>
    );
}