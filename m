Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016307;
	b=pgCemwvJ1sDb5mF/DFLZAKGI2zsSzqx6HZYbPocf9ixvE5NONBb1p6xlYnzWNGj3FGxp
	 iuqjt8IEoiXSR+YLGrnwd7Lg9aWrPlHjU/SuQAmJ83bV97IhSme482oonPTzuFDGlwhiY
	 ojR/uGVXfUVu5sHWIFW1EAS6qyuA7UhdG+MPw7K6lG7FBCNBLLUIlCxLLqlTuZmUIDvU6
	 t/VWyRbugKH4d3bkduux83s4Iwcbjtd3ezpoMkmPrvFg6/paay5QYUveLwcW2FJzFc5QV
	 K+g3gUOXlGStm7Gx68CuPRDp2tz+ufo8Y/NiD4elbJJfIjSrM8CRnfiVkVJYd2MDtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hHwLjwwExS5OVPwP91IzvB/u5MMK7faLjUwFmvtrsVY=;
	b=pT1GWRC717X7c3tvOrKqmLNLkiC9OfOKv1Klc9kRWtcEBn+BAQjfQdmtEUJ47LVLAH9L
	 EheaR0CozRMCyljvZQLNOMoEnGZIMN6oJrJqLTRL/xuMdFwHP3mCEyzCrVctS+UGIf3YH
	 rpDRO2fPGicLyjIxkT72XgWWxsRpk15bJBZvI5CJFdqkiCXvNXiTtQHeo8+W+eXfSHUdB
	 5+4zA6HEd08HDLdcaSVmNnn0yr6SxmvNLkWkgUsOO9akQekE/x2ZT4JhH3Us7a2J6bzIA
	 L9TI69trDaDURjoSwgI9tzLeVMGzqJ7McAiUpcNilfWxG7v56LzoO9Zi2Jdd17cdApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cupLLDKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD6E606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cupLLDKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A561F01564;
	Fri, 11 Dec 2026 19:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016306;
	bh=hHwLjwwExS5OVPwP91IzvB/u5MMK7faLjUwFmvtrsVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cupLLDKJAg9r5xfXJN+LGOM+GIJOi+J8+9V/fvnieAKyEccQZp9VYKsyIVFEDBfK0
	 hH2ZBDUqteq7NtLeP4bawQCI/9zNUqYF0HHGrRFxRsuiMcz3/HUAFtm21KFTn2w4VO
	 ZpvMVC1v0VpM3Ol6iR9jxQwBSHhUujuRarcBG0fyyZp7ZWBqvIgSB93WK0NEgGZsPi
	 Rg4ILeEdLGYfz28DOedCro7vCLuuVFm5QQGkZi9Y/6tjbVJj5vaRFkMf32lP9FFbWw
	 YVure5jOkZXFmsQo+4xOrlRF2sGSEVEdu9VgJOa4B/YNwd5YdYzY36TmuZn1vqnLe4
	 NDpY9BLQwwSWw==
Message-ID: <sashiko-outbox-264378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 Francis" <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org, drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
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
Date: Fri, 11 Dec 2026 19:11:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] handshake: validate cipher_type, secret length, and CCM limit
  on KeyUpdate
- [Medium] handshake: fix 32-bit jiffies wraparound in hs_ku_rx_record()
  rate limiter
- [Medium] net/tls: NULL deref in tls_hs_rekey() when setsockopt clears
  ctx->hs_ops
- [Low] handshake: document built-in keyupdate module parameters in
  kernel-parameters
- [Low] handshake: fix premature ku->asked update and RX race in
  hs_ku_tx_record()
- [Low] net/handshake: traffic secrets in DONE netlink skb not zeroized
  before free
--

commit d1c1d46d9c197e70e6bb73ce340124dbfe4edb9c
Author: Martin Belanger <martin.belanger@dell.com>

handshake: perform TLS 1.3 KeyUpdate

This commit adds an in-kernel tls_handshake_ops implementation in
net/handshake/keyupdate.c to send and process TLS 1.3 KeyUpdate records
and derive updated traffic keys via HKDF-Expand-Label.  When the
handshake agent passes traffic secrets in HANDSHAKE_CMD_DONE,
tls_handshake_done() attaches this handler to the kTLS socket.

> diff --git a/net/handshake/keyupdate.c b/net/handshake/keyupdate.c
> new file mode 100644
> index 0000000000000..6d6b3850f8b9d
> --- /dev/null
> +++ b/net/handshake/keyupdate.c
> @@ -0,0 +1,263 @@

[ ... ]

> +/* Section 5.5 allows 2^24.5 full-size records per AES-GCM key */
> +static unsigned long long keyupdate_records =3D BIT_ULL(24);
> +module_param(keyupdate_records, ullong, 0644);
> +MODULE_PARM_DESC(keyupdate_records,
> +		 "Records per TX key before a KeyUpdate (default 2^24)");
> +
> +static bool keyupdate_request;
> +module_param(keyupdate_request, bool, 0644);
> +MODULE_PARM_DESC(keyupdate_request,
> +		 "Test only: ask the peer to update in each KeyUpdate sent");

[Severity: Low]
Should handshake.keyupdate_records and handshake.keyupdate_request be
documented in Documentation/admin-guide/kernel-parameters.txt?

NET_HANDSHAKE is a bool Kconfig symbol, so net/handshake is always built
in and its module_param() definitions are kernel command-line parameters.
Also, keyupdate_request is described as test-only, so gating it behind
CONFIG_DEBUG_KERNEL would avoid exposing it in production kernels.

[ ... ]

> +	if (!ku->rx_count || time_after(jiffies, ku->rx_window + HZ)) {
> +		ku->rx_window =3D jiffies;
> +		ku->rx_count =3D 0;
> +	}
> +	if (++ku->rx_count > HS_KU_RX_MAX_PER_SEC) {
> +		net_warn_ratelimited("handshake: peer sent more than %d KeyUpdates in =
one second\n",
> +				     HS_KU_RX_MAX_PER_SEC);
> +		return -EBADMSG;
> +	}

[Severity: Medium]
Can this rate limiter spuriously abort long-lived connections on 32-bit
kernels?

ku->rx_window is an unsigned long, so on 32-bit architectures with
HZ=3D1000, time_after(jiffies, ku->rx_window + HZ) returns false for about
24.85 days once jiffies is more than 2^31 ticks past ku->rx_window + HZ.
During that period ku->rx_count is never reset, so legitimate KeyUpdates
accumulate until ++ku->rx_count exceeds HS_KU_RX_MAX_PER_SEC and returns
-EBADMSG, tearing down the TLS session.

Storing rx_window as u64 with get_jiffies_64() and time_after64() would
avoid the wraparound.

[ ... ]

> +	/* A reply must carry update_not_requested */
> +	if (!ku->reply && READ_ONCE(keyupdate_request) && !ku->asked) {
> +		request =3D HS_KU_REQUESTED;
> +		ku->asked =3D true;
> +	}

[Severity: Low]
Can ku->asked get stuck true on a failed send, or race with an incoming
KeyUpdate when keyupdate_request is enabled?

tls_tx_key_update() calls hs_ku_tx_record() before
tls_sw_sendmsg_locked() and only calls hs_ku_next_key() after the send
succeeds.  If tls_sw_sendmsg_locked() returns -EAGAIN (for example under
MSG_DONTWAIT), ku->asked remains true and retries send
HS_KU_NOT_REQUESTED.

On a blocking send, sk_stream_wait_memory() also drops lock_sock(sk)
after the record is already formatted:

CPU0 (TX)                         CPU1 (RX)
tls_tx_key_update()
  hs_ku_tx_record()
    ku->asked =3D true
    /* builds HS_KU_REQUESTED */
  tls_sw_sendmsg_locked()
    sk_stream_wait_memory()
      /* releases lock_sock */
                                  tls_sw_recvmsg()
                                    hs_ku_rx_record()
                                      ku->asked =3D false
                                      ku->reply =3D true
      /* reacquires lock_sock */
    /* sends HS_KU_REQUESTED */   <-- reply carries update_requested
  hs_ku_next_key()
    ku->reply =3D false

Deferring the ku->asked update to hs_ku_next_key() avoids the stuck
state on send errors.

[ ... ]

> +int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *=
rx,
> +			       unsigned int len)
> +{
> +	struct tls_context *ctx;
> +	struct hs_keyupdate *ku;
> +	u64 limit;
> +	int rc;
> +
> +	if (len !=3D SHA256_DIGEST_SIZE && len !=3D SHA384_DIGEST_SIZE)
> +		return -EINVAL;

[ ... ]

> +	/* ChaCha20-Poly1305 has no record limit */
> +	limit =3D ctx->prot_info.cipher_type =3D=3D TLS_CIPHER_CHACHA20_POLY130=
5 ?
> +		0 : READ_ONCE(keyupdate_records);

[Severity: Medium]
Should handshake_keyupdate_attach() validate ctx->prot_info.cipher_type
against len and reject unsupported TLS 1.3 suites?

validate_crypto_info() in net/tls/tls_main.c permits TLS_CIPHER_SM4_GCM
and TLS_CIPHER_SM4_CCM with TLS 1.3.  Because SM3 also has a 32-byte
digest, SM4 sockets pass the length check and hs_hkdf_expand_label()
then derives keys with HMAC-SHA256 instead of HMAC-SM3 on the first
KeyUpdate, breaking the connection.  A mismatched secret length for a
supported suite (such as 32 bytes with TLS_CIPHER_AES_GCM_256) is also
accepted and hashed with the wrong HMAC.

In addition, TLS_CIPHER_AES_CCM_128 uses the default keyupdate_records
limit of 2^24, which exceeds the RFC 8446 / RFC 9846 section 5.5 limit
of 2^23 full-size records.

Switching on ctx->prot_info.cipher_type to verify len per suite, return
-EOPNOTSUPP for SM4 and unknown ciphers, and cap AES-CCM-128 at 2^23
would address these cases.

> +	rc =3D tls_set_handshake_ops(sk, &hs_ku_ops, ku, limit);

[Severity: Medium]
Can attaching hs_ku_ops here trigger a NULL pointer dereference in
tls_hs_rekey() if setsockopt(SOL_TLS, TLS_TX/TLS_RX) runs concurrently
during a KeyUpdate?

This race was introduced in commit "tls: let an in-kernel handler
process post-handshake messages" and becomes reachable here.
do_tls_setsockopt() acquires only lock_sock(sk) without ctx->tx_lock for
TLS_TX and TLS_RX, while tls_tx_key_update() can drop lock_sock(sk) in
sk_stream_wait_memory():

CPU0 (sendmsg)                    CPU1 (setsockopt)
tls_sw_sendmsg()
  mutex_lock(&ctx->tx_lock)
  lock_sock(sk)
  tls_tx_key_update()
    tls_sw_sendmsg_locked()
      sk_stream_wait_memory()
        /* releases lock_sock */
                                  do_tls_setsockopt(TLS_TX/TLS_RX)
                                    lock_sock(sk)
                                    do_tls_setsockopt_conf()
                                      tls_clear_handshake_ops(ctx)
                                        hs_ku_release(ctx->hs_priv)
                                        ctx->hs_ops =3D NULL
                                    release_sock(sk)
        /* reacquires lock_sock */
    tls_hs_rekey(sk, true)
      ctx->hs_ops->next_key(...)  <-- NULL pointer dereference

Holding ctx->tx_lock across TLS_TX/TLS_RX key updates (or rechecking
ctx->hs_ops before calling tls_hs_rekey()) would prevent this.

> diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
> index 7567150c2a4f9..dcc45731b7084 100644
> --- a/net/handshake/tlshd.c
> +++ b/net/handshake/tlshd.c
> @@ -85,6 +85,30 @@ static void tls_handshake_remote_peerids(struct tls_ha=
ndshake_req *treq,
>  	}
>  }
> =20
> +/* The handshake agent passed the TLS 1.3 traffic secrets: let
> + * net/handshake perform KeyUpdate. Without them, or on error, the
> + * session works as before.
> + */
> +static void tls_handshake_keyupdate(struct sock *sk, struct genl_info *i=
nfo)
> +{
> +	struct nlattr *tx =3D info->attrs[HANDSHAKE_A_DONE_TX_SECRET];
> +	struct nlattr *rx =3D info->attrs[HANDSHAKE_A_DONE_RX_SECRET];
> +	int rc;
> +
> +	if (!tx || !rx)
> +		return;
> +	if (nla_len(tx) !=3D nla_len(rx)) {
> +		pr_warn_ratelimited("handshake: TX and RX secret lengths differ\n");
> +		return;
> +	}
> +
> +	rc =3D handshake_keyupdate_attach(sk, nla_data(tx), nla_data(rx),
> +					nla_len(tx));
> +	if (rc)
> +		pr_warn_ratelimited("handshake: KeyUpdate not available (%d)\n",
> +				    rc);
> +}

[Severity: Low]
Should the TX and RX traffic secrets in the incoming netlink sk_buff be
cleared with memzero_explicit() before the sk_buff is freed?

keyupdate.c scrubs its own copies via memzero_explicit() and
kfree_sensitive(), but the raw secrets in HANDSHAKE_A_DONE_TX_SECRET and
HANDSHAKE_A_DONE_RX_SECRET remain in the netlink sk_buff when genetlink
frees it.  Wiping both attribute payloads in handshake_nl_done_doit()
before returning (as wg_set_device_doit() does) would cover both the
success path and early error or non-zero-status exits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-keyupdate-=
handshake-rfc-v1-0-42c927f5b26c@gmail.com?part=3D4
