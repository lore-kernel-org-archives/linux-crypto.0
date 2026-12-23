Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045952;
	b=U/JFUgmUzIkFy1BNpjszXzkqdw/9TY2nG4hLqGeLVj0F74qovHMf5mKCbQ9oMN0+/4mr
	 VOMMgD92x/KxSVINIQQSf4bCJa3aL/PCyHES8JLwlDdWPnmw3E5Qn9IYIL+nWMlHjnh8z
	 tiBr/StGP17ATad00WbBhNBquNWPwLk8ML+NC8WWdmJxulrcmFRGZxTQQDMsRQkAl+OpX
	 QwegzTIJAq8EBEOVgQ/4ro2pFW8Qa1uJw+ZAlBVjCmyidAnAXZDNEhXX0BhHhe3cRt92T
	 8dEopQTvbMf9vfGdM+xQ3XFrgfRiaFWgNDYmb/8nosMBJWYnV30/jNstMuKgUydSykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n4uCm3tuyQRfpcJzsTBnfWRXKLQA1Re6873JdkPI4LY=;
	b=rEZwGmh7rEHx3nMwXGtSwxIM9VffCYCpttP2tIoNPrYlaW0YGCf/hRkgh8PWFnWXJc7r
	 5qmkf2pexzzrcN/Z8EXsicrbdFrN6K3H87A31Znkumtiio1rAABK7zZuH3iDv6VLzxAfL
	 MWuQ8o28u4gVl5WzcgYI67Sy03xXyKLn2bdBoQzCwDOr+e/h+UvQXJnefJyMrolhcAV2P
	 VhHkqQwm4eUggJnn6eREmgPfReG8hsfGjnp3Bl54d+szuG9fvbmouPAy/ASJLedNIW8bR
	 Zwta5ayO9Wuu/MoBKVKAf4pgIsJYr1o0DTurgEXTlWiXxz/FMvGVg/8nJi+c9HRtvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4EwySLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC22606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 17:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4EwySLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449431F000D9;
	Wed, 23 Dec 2026 17:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045951;
	bh=n4uCm3tuyQRfpcJzsTBnfWRXKLQA1Re6873JdkPI4LY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X4EwySLH2yS8CYsS9ZwGcJZxT6HD81edFyzfZvyao02Jm9y4ene4z7w0geHTqBR0k
	 gCOW8+tGsq0yy65RETgXoo49N+6Rl/XM0OnYV0MMs5uKuOj9MQsTj7/0+hZvjEqJDv
	 nu7KtNY5FI3XtLU3DKQmjOz2thiPNOxu3w6S/QsV5F4Vt2TPDWtR2m77eRK3P6TyzB
	 f/5y9UwQ4W2fsCzx+9spr1AM8jvLKzil/a7M2Zf0eo+YWT/+4u3Y9+8RM20PurdP5O
	 IBSeHbvbekU84gHhqFRdsFmi1vEtqrVrknV1Vrc302sMRvoQ0kBZuX0KPDOBbpB6rp
	 kwKGvFGCpmfdA==
Message-ID: <sashiko-outbox-286459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: af_alg: reject partial skcipher requests
 without export state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Ard
 Biesheuvel" <ardb@kernel.org>
In-Reply-To: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 17:12:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] crypto: rejecting zero statesize breaks AF_ALG skcipher
  recvmsg()
- [Medium] crypto: missing iov_iter_revert() on -EOPNOTSUPP in
  _skcipher_recvmsg()
- [Low] crypto: commit message misstates xts(aes) lskcipher and
  statesize
--

commit e5cfec0116cfd2525e26ca17a6102216387a1f8f
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

crypto: af_alg: reject partial skcipher requests without export state

This commit rejects non-final AF_ALG skcipher recvmsg() requests with
-EOPNOTSUPP when the underlying skcipher reports statesize =3D=3D 0.

> Algorithms such as xts(aes) using the generic lskcipher
> path report statesize =3D=3D 0 and use no-op export/import callbacks, so =
no
> state is preserved while the request IV is advanced.

[Severity: Low]
Is this description of xts(aes) and statesize accurate?

Neither xts(aes) implementation uses lskcipher: xts-aes-lib in crypto/aes.c
is a struct skcipher_alg, and the generic xts template in crypto/xts.c
registers a CRYPTO_ALG_TYPE_SKCIPHER instance.

Also, statesize =3D=3D 0 with no-op export/import callbacks does not mean
chaining state is lost.  IV-chained modes keep their state in ctx->iv;
crypto_aes_xts_encrypt() and crypto_aes_xts_decrypt() fail on split
requests because they pass cont =3D false and re-encrypt req->iv as a tweak.

> diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
> index cece9cf387ccd..dcdf724a8f978 100644
> --- a/crypto/algif_skcipher.c
> +++ b/crypto/algif_skcipher.c
> @@ -86,6 +86,9 @@ static int algif_skcipher_export(struct sock *sk, struc=
t skcipher_request *req)
>  	tfm =3D pask->private;
> =20
>  	statesize =3D crypto_skcipher_statesize(tfm);
> +	if (!statesize)
> +		return -EOPNOTSUPP;
> +
>  	ctx->state =3D sock_kmalloc(sk, statesize, GFP_ATOMIC);
>  	if (!ctx->state)
>  		return -ENOMEM;
> @@ -149,6 +152,12 @@ static int _skcipher_recvmsg(struct socket *sock, st=
ruct msghdr *msg,
>  		cflags |=3D CRYPTO_SKCIPHER_REQ_NOTFINAL;
>  	}
> =20
> +	if ((cflags & CRYPTO_SKCIPHER_REQ_NOTFINAL) &&
> +	    !crypto_skcipher_statesize(tfm)) {
> +		err =3D -EOPNOTSUPP;
> +		goto free;
> +	}

[Severity: Critical]
Won't rejecting statesize =3D=3D 0 break streaming and multi-chunk AF_ALG
operations for every skcipher in the kernel?

crypto_skcipher_statesize() only reports extra internal state beyond the
IV.  IV-chained modes such as cbc(aes) and ctr(aes) carry their chaining
state in ctx->iv, and stateless modes such as ecb(aes) need none, so
every registered skcipher in the tree legitimately reports statesize =3D=3D=
 0.

Because _skcipher_recvmsg() sets CRYPTO_SKCIPHER_REQ_NOTFINAL for
MSG_MORE streaming, partial recvmsg() reads, and even single-shot
messages larger than af_alg_rcvbuf(sk), this regression breaks existing
userspace callers instead of only rejecting non-chainable modes like xts.

The same check in algif_skcipher_export() shares this flaw and is also
unreachable behind the check in _skcipher_recvmsg().

[Severity: Medium]
Does this error path leave msg->msg_iter advanced by len unwritten bytes?

af_alg_get_rsgl() already advanced msg->msg_iter by len + excess, and the
block above only reverted excess.  Jumping to free without calling
iov_iter_revert(&msg->msg_iter, len) leaves the iterator shifted when
sock_read_iter() writes msg.msg_iter back to the caller.

Under io_uring, __io_read() turns -EOPNOTSUPP with force_nonblock into
-EAGAIN before iov_iter_restore().  Since af_alg_poll() reports EPOLLIN
while ctx->used is non-zero, the retry runs with the shifted iterator and
either returns a spurious 0-byte EOF or writes at a +len buffer offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170155.7577=
8-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
