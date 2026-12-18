Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600555;
	b=4T3ruNcSPNlWG7Fnb2DT8Wz+1AUQHtx7dO3mQ+8aQXSxw4NOy3cnCocmaihP16X54iqN
	 /YQBORdpACZ+1g8v4CfB6GttWxhxLnSZoVH/WbmBsWM1mhgRiyCmEJWShWc2cwnYSaZIk
	 Cc7kDQeV750h6WDNMZ4e6/D90h43Gl1PBrakSuryrdkXiFOJmWocG+VIq4VCKZ245+pU1
	 EiJly41jFYIHqo68xFrmD8LOudF9dz6ge8FQX8iE80PPjZvxEjmTgL++XIDOWWWYKMdlt
	 VWsl3yLfFDXbO2T7jCUTN2laXdnzdFHxy+CyX1H5REsVyeSF40G9aItHB1gA0hqmohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q4MHmSWCCmfAY7EtUoVeylpHqcYVBiEbhWRTCNyw0TQ=;
	b=hQ25mmGcrGrHXEeMxf4+iTA6Vvayl81ZplbJ6SVh3W/WeVy13QjCVlqY968qIKAN4Wju
	 2Cqignur4j4RyKm2Il+wVF1bFOtPI62eQ7z47i/fRIZEYfocmLanjore9FSQbycbBEBxd
	 +ZUBpcJeRlkHg+JJpqxvUuH9kv5GgbCXQfovgDBFWQYgUc0+z2kwpGVXz/PjqWn4lWKNB
	 mxqDkPn2lPjkfa+G/8AzkPj3BSQc4kjjjrJNr2yTNXeufaikjz5LpsbQav6RQxOVE5mro
	 qfrwM7Ky4rHSh42tQrmPj9/NT+lb9Td7zicvpCEscvYnS/LvYfT4znO/qiwfU4IgYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Fz5rMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28919606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 13:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Fz5rMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF1C1F000DD;
	Fri, 18 Dec 2026 13:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600554;
	bh=Q4MHmSWCCmfAY7EtUoVeylpHqcYVBiEbhWRTCNyw0TQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D7Fz5rMyWbIDuR60S9FAmBqN+YXFVcDhPN+l98EzpWJnFojH4QWZOy77Yrfk0DEih
	 ZsaWSWhUL229iVQPSaCGuQKJkI+axqMtZA8njXtWgzU1VVbnXKo6hn4vytF8WzWVTW
	 ygun/uVbJF8mLAuJqn+mi+ps2R7Q0FZQksHGQYhKs5F9bnziKfPL6UM/2D1+Ru5E2E
	 FHY0vasIevknCHfOWk9JvPS5s2FxN6W7jAnzo3QRCCshnybnyysLxKiAZRwSE8u+QD
	 rFaLYQxI4ahRZ2Q20U0rhCdtxr8E94PpaO5+PggP5N2kgK5NsWmJgZ56AZ/+HebY5P
	 B6J8hdWsKphoA==
Message-ID: <sashiko-outbox-277786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v3 4/4] handshake: perform TLS 1.3
 KeyUpdate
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
In-Reply-To: <20261217-keyupdate-handshake-rfc-v3-4-e45efc101fde@gmail.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-4-e45efc101fde@gmail.com>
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
Date: Fri, 18 Dec 2026 13:29:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] handshake: hs_ku_rx_record() mishandles coalesced and
  fragmented records
- [Medium] handshake: handshake_keyupdate_attach() ignores pending RX
  key_update_pending
- [Low] handshake: unsynchronized 64-bit access to keyupdate_records
  module parameter
--

commit f3181fc3482766cd573fb8e6dc7304709e9f5149
Author: Martin Belanger <martin.belanger@dell.com>

handshake: perform TLS 1.3 KeyUpdate

This commit adds in-kernel TLS 1.3 KeyUpdate handling for kTLS sockets
whose handshake ran through net/handshake, deriving next keys with HKDF
and rotating keys on TX record limits or peer KeyUpdate messages.

> diff --git a/net/handshake/keyupdate.c b/net/handshake/keyupdate.c
> new file mode 100644
> index 0000000000000..4bdd658fce40e
> --- /dev/null
> +++ b/net/handshake/keyupdate.c
> @@ -0,0 +1,391 @@

[ ... ]

> +static int hs_ku_rx_record(struct sock *sk, void *priv, struct sk_buff *=
skb,
> +			   const struct tls_rekey_ops *rekey)
> +{
> +	const struct strp_msg *rxm =3D strp_msg(skb);
> +	struct hs_keyupdate *ku =3D priv;
> +	union tls_crypto_context info;
> +	u8 next[HS_KU_MAX_SECRET] =3D {};
> +	u64 now =3D get_jiffies_64();
> +	u8 data[HS_KU_MSG_SIZE];
> +	unsigned int noio;
> +	int rc;
> +
> +	/* Section 5.1 does not allow an empty handshake record */
> +	if (!rxm->full_len || skb_copy_bits(skb, rxm->offset, data, 1))
> +		return -EBADMSG;
> +	if (data[0] !=3D TLS_HANDSHAKE_KEYUPDATE)
> +		return 0;
> +
> +	/* A KeyUpdate must end its record (section 5.1) */
> +	if (rxm->full_len !=3D sizeof(data) ||
> +	    skb_copy_bits(skb, rxm->offset, data, sizeof(data)))
> +		return -EBADMSG;

[Severity: Medium]
Does hs_ku_rx_record() handle coalesced or fragmented TLS 1.3 handshake
records?

RFC 8446 and RFC 9846 section 5.1 allow handshake messages to be coalesced
in a single record or fragmented across records, requiring only that a
KeyUpdate align with the end of a record boundary.  Because this function
only inspects the first byte and enforces rxm->full_len =3D=3D 5, a record
coalescing NewSessionTicket followed by KeyUpdate returns 0 without
rotating the RX key, causing AEAD decryption failures on later records.

A continuation fragment of a fragmented handshake message whose first
payload byte happens to be 0x18 (TLS_HANDSHAKE_KEYUPDATE) is also
misclassified as a KeyUpdate and aborts the connection via tls_err_abort().
Likewise, a 5-byte KeyUpdate split across two records fails the length
check and aborts the connection with -EBADMSG.

[ ... ]

> +int handshake_keyupdate_attach(struct sock *sk, const u8 *tx, const u8 *=
rx,
> +			       unsigned int len)
> +{

[ ... ]

> +	rc =3D -EBUSY;
> +	if (ctx->handshake.ops)
> +		goto out;

[Severity: Medium]
Can handshake_keyupdate_attach() wedge RX if a peer KeyUpdate was already
received before HANDSHAKE_CMD_DONE runs?

If a receive runs on the socket after initial TLS_RX setsockopt and before
handshake_keyupdate_attach() acquires lock_sock(sk),
tls_check_pending_rekey() sees ctx->handshake.ops =3D=3D NULL and sets
rx_ctx->key_update_pending =3D true without changing ctx->crypto_recv.
handshake_keyupdate_attach() then matches the initial keys and installs
ctx->handshake.ops without checking key_update_pending.

Once both key_update_pending and ctx->handshake.ops are set,
tls_rx_rec_wait() returns -EKEYEXPIRED, tls_sk_poll() suppresses EPOLLIN,
and do_tls_setsockopt_conf() rejects userspace TLS_RX rekey with -EBUSY,
leaving no path to clear key_update_pending.  Checking
READ_ONCE(tls_sw_ctx_rx(ctx)->key_update_pending) under lock_sock(sk) and
refusing to attach when set would avoid this.

[ ... ]

> +	ku->cipher =3D c;
> +	ku->limit =3D c->limit;
> +	if (c->limit !=3D U64_MAX)
> +		ku->limit =3D min_not_zero(READ_ONCE(keyupdate_records),
> +					 c->limit);

[Severity: Low]
Can READ_ONCE(keyupdate_records) race with sysfs updates to the module
parameter?

keyupdate_records is an unsigned long long exposed with 0644 permissions
via module_param(keyupdate_records, ullong, 0644).  Writes through sysfs
hold kernel_param_lock() and update it with an unmarked 64-bit store in
_kstrtoull(), while handshake_keyupdate_attach() reads it under
lock_sock(sk) without kernel_param_lock().

This triggers a KCSAN data race on all architectures, and on 32-bit
systems a concurrent update (for example between 0x100000001 and 0) can
tear into 1 and force a KeyUpdate on every transmitted record.  Since
every cipher honoring keyupdate_records has a limit of at most 2^24, using
a 32-bit parameter or a custom kernel_param_ops setter with WRITE_ONCE()
avoids both the data race and 32-bit tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-keyupdate-=
handshake-rfc-v3-0-e45efc101fde@gmail.com?part=3D4
