Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600552;
	b=elYPgKD4Ueb18ZtRyayolB5++ZuixELNGHCWC8kg1DMpVGK48/4x6lxIUv5dbvalnZOK
	 8Jyuw/kdH+15C2JngNVUn/6CU8IOR0oKX63n/Q6z9DzVSkHMoFURMR1RoJ0GEqL4eBaIA
	 zD36rYUnC4tFtA6Y2ew/jktgZX/aAkJyf3t1DYZxc9loo1VddUl0I5uqRCgNkA+oZ+tDC
	 VZK9jSyC9r8/uzEAMftU8AIsgALGTZi8gitU7PvAHu5Fi2hGZzL1PC+aUNfrTM5JJ1RoG
	 soz92Xau7tN8spiQKYvhAvmdLTek6/ebBQY71KXnT6GwtcuiltEkHOhOT3JhKSRpcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H9l2Al/6M3a/q4QkFblWpH1xr4LVBUSstKrkIO6OigM=;
	b=rBTleHD1wdDxNumzfoFeN3xxPLleObamFPYtk2+0PgWIwr5OKvxi/OBG+Z9zVtZlixWq
	 jdkgqW9GXOKN+7bIs5hNCdZV3x2u7z4o7ivs/B5DQjgGsScEzihMoCgvO1cVJZ/i/1yAO
	 ZeahW36mW7JDgb+Iu65PWAptpDEIuFR4UNPCxMLeHwNCHOSxF7M7B5H+SpxemgBaTkwxE
	 t2OJM+l6e6QW0+LlhyI1nhSVraviDPgGtq8wnemDgmsVvEmBzrsprJRDBZ7XtkcxtTEcL
	 kTJqek18zGfT4sLerLpCNxupImV+Q07d7eJk0+qDo37DmJ5RA9+4Z7Xc3IWq8lP1lAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeWFuCqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E75606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeWFuCqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1F21F000E7;
	Fri, 18 Dec 2026 13:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600552;
	bh=H9l2Al/6M3a/q4QkFblWpH1xr4LVBUSstKrkIO6OigM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QeWFuCqsU/POk5wSB+iwxb9skBe/tRa975v6Ph3X4IBE5lP0p0wZLvQLBAWL+Si/z
	 w7ZNsPU+Ex3mCFfkX7D1TFuCNCNiO4l6W8NGNYTT4002VZM0Zy1kvemVKPS2OpI2/g
	 zvuRx7hrC//7u1+g1p9ABLiM/PcgUbkIdJj1lBxjnjfry5F4k2Z9w5R1wCt5AL3B36
	 9u5o4V1vJjaZSnYGQcqPeL95H4hQxdsbxGctgZLgQ7xCbrE85bmpdhzbENHgLWZG/y
	 iYS/XxzETuh1/pm6aWKIC0yqyIB90+HVBOWpwhHT6jVBsCz8MuauaeCT95g97aIwVB
	 xklPun1KjULOA==
Message-ID: <sashiko-outbox-277784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v3 2/4] tls: let an in-kernel handler
 perform KeyUpdate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Martin Belanger" <martin.nvme.dev@gmail.com>, "Sabrina Dubroca" <sd@queasysnail.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, "Donald Hunter" <donald.hunter@gmail.com>,
 =?utf-8?b?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, "Hannes
 Reinecke" <hare@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoIELDtmhtd2FsZGVy?= <christoph.boehmwalder@linbit.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Alistair
 Francis" <alistair.francis@wdc.com>, "David Laight" <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261217-keyupdate-handshake-rfc-v3-2-e45efc101fde@gmail.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-2-e45efc101fde@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:29:10 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] tls: consumed handshake records reset empty_run and bypass RX
  burst limit
- [Medium] tls: cold cacheline reads of handshake fields on every SW TX
  record
- [Medium] tls: sk_stream_error() clears sk_err and drops aborts in
  KeyUpdate send
- [Medium] tls: rx_record() error leaves strp msg_ready set after
  rec_seq advance
- [Medium] tls: unlocked double-read of sk_err races with SO_ERROR in
  KeyUpdate
- [Low] tls: undocumented socket lock drop in tls_rekey_ops
  send_key_update()
--

commit 72114480d8fda190974938439989bdc3c2e01b04
Author: Martin Belanger <martin.belanger@dell.com>

tls: let an in-kernel handler perform KeyUpdate

This commit adds struct tls_handshake_ops and struct tls_rekey_ops so an
in-kernel handshake handler can process received TLS 1.3 KeyUpdate records
and trigger TX key updates from kTLS without user space involvement.

> diff --git a/include/net/tls.h b/include/net/tls.h
> index 0b001b8ab1c3b..cf95602b20961 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -225,6 +225,58 @@ struct tls_prot_info {
>  	u16 tail_size;
>  };
> =20
> +/**
> + * struct tls_rekey_ops - what kTLS does for a handshake handler
> + * @send_key_update: send @msg, a KeyUpdate record, with the current TX =
key
> + *	and then install @next. If the record could not be encrypted, e.g.
> + *	-EAGAIN, the current key stays in use and the handler can try again
> + *	at the next tx_record() call. Any later error ends the connection.
> + *	Only for use in tx_record().
> + * @install_rx_key: install @next for the records after the current one.
> + *	Only for use in rx_record().
> + */
> +struct tls_rekey_ops {
> +	int (*send_key_update)(struct sock *sk, struct msghdr *msg,
> +			       size_t size, struct tls_crypto_info *next);
> +	int (*install_rx_key)(struct sock *sk, struct tls_crypto_info *next);
> +};
> +
> +/**
> + * struct tls_handshake_ops - in-kernel handler of post-handshake messag=
es
> + * @rx_record: handle a received handshake record. Return 1 if the handl=
er
> + *	consumed it, 0 to pass it to the reader, or a negative errno to end
> + *	the connection.
> + * @tx_record: the TX key reached the @tx_limit of the handler: send a
> + *	KeyUpdate and install the next key. @flags are the flags of the
> + *	current send. Return 0 to go on with the data, or a negative errno.
> + * @release: free @priv, when the socket is closed.
> + *
> + * All calls are made with the socket locked, tx_record() also with
> + * tx_lock held.
> + */

[Severity: Low]
Should the kernel-doc for send_key_update() and struct tls_handshake_ops no=
te
that send_key_update() can sleep and temporarily drop the socket lock?

tls_sw_send_key_update() calls tls_sw_sendmsg_locked(), which can block in
sk_stream_wait_memory() and release lock_sock(sk) while keeping only
tx_lock.  Because rx_record() only requires lock_sock(sk), a concurrent
reader can invoke rx_record() on the same priv and ctx->handshake while
tx_record() is suspended inside send_key_update().

[ ... ]

> @@ -267,6 +319,8 @@ struct tls_context {
>  	union tls_crypto_context crypto_send;
>  	union tls_crypto_context crypto_recv;
> =20
> +	struct tls_handshake_handler handshake;
> +
>  	struct list_head list;
>  	refcount_t refcount;
>  	struct rcu_head rcu;

[Severity: Medium]
Does placing handshake at the cache-cold tail of struct tls_context pull co=
ld
cache lines on every SW kTLS transmit?

tls_sw_sendmsg_locked() unconditionally reads tls_ctx->handshake.ops on eve=
ry
transmitted record for all SW kTLS sockets, and also reads
tls_ctx->handshake.tx_limit on every data record when a handler is attached.
After crypto_send and crypto_recv, handshake.ops and handshake.tx_limit
straddle two cold 64-byte cache lines.  Keeping the hot TX rekey limit or a
gating flag in struct tls_sw_context_tx (or in the existing hole in the
read-only cache line of struct tls_context) would avoid those cold loads.

[ ... ]

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index a1c31398d763d..26fcce32b17f6 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -1027,6 +1050,47 @@ static int tls_sw_sendmsg_locked(struct sock *sk, =
struct msghdr *msg,
>  	return copied > 0 ? copied : ret;
>  }
> =20
> +static int tls_sw_send_key_update(struct sock *sk, struct msghdr *msg,
> +				  size_t size, struct tls_crypto_info *next)
> +{
> +	struct tls_sw_context_tx *ctx =3D tls_sw_ctx_tx(tls_get_ctx(sk));
> +	int ret;
> +
> +	/* A control record closes the open record first, so all data
> +	 * written so far goes out with the current key, ahead of it.
> +	 */
> +	ret =3D tls_sw_sendmsg_locked(sk, msg, size);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* The length counts the bytes taken from @msg. It does not tell
> +	 * that the record was encrypted, or that TCP accepted it.
> +	 */
> +	if (ret !=3D size || ctx->open_rec || sk->sk_err ||
> +	    sk->sk_shutdown & SEND_SHUTDOWN)
> +		ret =3D sk->sk_err ? -sk->sk_err : -EPIPE;
> +	else
> +		ret =3D tls_encrypt_async_wait(ctx);
> +	if (!ret)
> +		ret =3D tls_install_crypto_info(sk, 1, next);

[Severity: Medium]
Can a concurrent getsockopt(SO_ERROR) clear sk->sk_err between the two loads
in the ternary, causing ret to become 0?

sk_getsockopt(SO_ERROR) clears sk->sk_err via sock_error(sk) without holding
lock_sock(sk):

CPU0                                 CPU1
tls_sw_send_key_update()
  if (... || sk->sk_err || ...)
    if (sk->sk_err)  /* non-zero */
                                     sk_getsockopt(SO_ERROR)
                                       sock_error(sk)
                                         xchg(&sk->sk_err, 0)
      ret =3D -sk->sk_err;  <-- reads 0
  if (!ret)
    tls_install_crypto_info(...)  <-- skips wait, installs key

Reading int err =3D READ_ONCE(sk->sk_err) once into a local variable avoids
both the TOCTOU window and the plain-load data race.

> +	if (ret) {
> +		TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYERROR);
> +		tls_err_abort(sk, ret);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Can sk_stream_error() in tls_sw_sendmsg_locked() clear sk->sk_err and hide
KeyUpdate send failures?

tls_sw_sendmsg_locked() calls sk_stream_error() before returning
copied > 0 ? copied : ret, and sk_stream_error() zeroes sk->sk_err via
sock_error(sk) whenever err =3D=3D -EPIPE.  If tls_tx_records() fails with
-ENOMEM after the KeyUpdate record is encrypted (copied =3D=3D size,
ctx->open_rec =3D=3D NULL), tls_sw_sendmsg_locked() jumps to wait_for_memor=
y,
where sk_stream_wait_memory() sees sk->sk_err !=3D 0 and returns -EPIPE.
sk_stream_error() then clears sk->sk_err back to 0 and returns copied =3D=3D
size, so tls_sw_send_key_update() installs the next TX key on an aborted
connection.

The same clearing happens on the outer path: when tls_sw_send_key_update()
aborts with tls_err_abort(sk, -EPIPE) and returns -EPIPE, the outer
tls_sw_sendmsg_locked() passes -EPIPE to sk_stream_error(), wiping sk->sk_e=
rr
back to 0 and hiding the abort if outer copied > 0.  Likewise, if an inner
sk_stream_wait_memory() observes a concurrent fatal sk->sk_err, inner
sk_stream_error() clears sk->sk_err and an outer send with copied > 0 drops
the error.

[ ... ]

> @@ -1565,6 +1632,24 @@ static int tls_check_pending_rekey(struct sock *sk=
, struct tls_context *ctx,
>  	if (likely(tlm->control !=3D TLS_RECORD_TYPE_HANDSHAKE))
>  		return 0;
> =20
> +	/* With an in-kernel handler, the KeyUpdate is handled here: the
> +	 * handler installs the next RX key, and the record is not passed
> +	 * to the reader. Without one, user space has to set the new key.
> +	 */
> +	if (ctx->handshake.ops) {
> +		err =3D ctx->handshake.ops->rx_record(sk, ctx->handshake.priv,
> +						    skb, &tls_sw_rekey_ops);
> +		if (err > 0)
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYRECEIVED);
> +		if (err < 0) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYERROR);
> +			tls_err_abort(sk, err);
> +			/* callers free the record only on success */
> +			consume_skb(skb);
> +		}
> +		return err;
> +	}

[Severity: Medium]
When rx_record() returns a negative error, does leaving ctx->strp.msg_ready
set cause the next read to re-decrypt the already-processed record?

tls_rx_one_record() already incremented tls_ctx->rx.rec_seq before calling
tls_check_pending_rekey(), and all three callers skip tls_rx_rec_done(ctx) =
on
err < 0 without stopping ctx->strp.  If earlier data was copied in the same
recvmsg() or read_sock() call, that call returns copied,
tls_rx_reader_release() fires a spurious saved_data_ready() wakeup, and
tls_sk_poll() keeps reporting EPOLLIN.

On the next read, tls_rx_rec_wait() bypasses its sk->sk_err check while
tls_strp_msg_ready(ctx) is true, so tls_rx_one_record() re-decrypts the same
ciphertext with the incremented rx.rec_seq, falsely increments
LINUX_MIB_TLSDECRYPTERROR, and overwrites sk->sk_err with EBADMSG.

[ ... ]

> @@ -1926,6 +2012,11 @@ int tls_sw_recvmsg(struct sock *sk,
>  		err =3D tls_rx_one_record(sk, msg, &darg);
>  		if (err < 0)
>  			goto recv_end;
> +		if (err > 0) {
> +			tls_rx_rec_done(ctx);
> +			consume_skb(darg.skb);
> +			continue;
> +		}

[Severity: High]
Can a remote peer bypass the 128-record ctx->empty_run burst limit by
interleaving KeyUpdate records with empty data records?

tls_rx_one_record() resets ctx->empty_run to 0 for every non-data record
before tls_check_pending_rekey() runs:

net/tls/tls_sw.c:tls_rx_one_record() {
    ...
	if (rxm->full_len ||
	    tls_msg(darg->skb)->control !=3D TLS_RECORD_TYPE_DATA)
		ctx->empty_run =3D 0;
	else if (unlikely(++ctx->empty_run > 128))
		tls_strp_abort_strp(&ctx->strp, -EBADMSG);

	return tls_check_pending_rekey(sk, tls_ctx, darg->skb);
}

Previously, non-data records always exited the receive loop, so resetting
empty_run could not extend a single burst.  Now, when rx_record() consumes a
KeyUpdate (err > 0), tls_sw_recvmsg(), tls_sw_splice_read(), and
tls_sw_read_sock() discard the skb and continue looping without sleeping,
checking signal_pending(), flushing backlog, or returning control.

Interleaving 128 zero-padded empty TLS 1.3 data records (each scanned
byte-by-byte in tls_padding_length()) with one KeyUpdate resets
ctx->empty_run each round.  Eight rounds easily exceed one second, resetting
the handler's per-second KeyUpdate limit as well and pinning the reader
indefinitely under lock_sock(sk).  Counting consumed handshake records
(err > 0) toward ctx->empty_run instead of resetting it would preserve the
128-record burst bound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-keyupdate-=
handshake-rfc-v3-0-e45efc101fde@gmail.com?part=3D2
