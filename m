Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992840;
	b=GPidxklxGZgqbmqbWmY7rCnO+FGH9UqJEkF38oPu4zwVxRj8RRFdbibiGY0hzQhrjNrC
	 7aH0JuQEKK0EdDUMwMb/YvPKPJv5qB1H330oAkLZJG8SE38DPkLFJja2cHHFTIcKxpBmT
	 YjqYgkMpE5yANsg8VYBkXRL0el7rXFQt4rBYUTGkPYTtJ8JUxC38Do+7954MRt5s0hDGG
	 lNMgFoqdrrwAiqpPEZQnME33CoBDex1ccxwv6p7zmkwpYV5MgwVcaTGUWIGzzXOpJf24Y
	 t6L17mrD61mYHLwAt4GnKE+it3JgBeyLtLl4LtHkU/9fQcHfB862PhvCR4GJSAMFAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jfXQsl9/9l9fwkSM1BkZik+itJTEs1MmUmKs/576fiQ=;
	b=edA0TMKzt+vcJNtRaqOm7Eh40O069wqmYb+t/Izx7xP9xguo+Clvvi++fLoOgKSGJGjx
	 6UEQZHbx92yTkvjPR5Xl9eUQRPTlx5cuhUcS4zYou9PfotW6/yA5q35H+4XBkL29+gej5
	 wpT9758RV7Fzfz3wj48I39Nn6wIe5QS/Q+2+NacVSmeFRhFhR722ycWMIW13tsj/WKHob
	 TeSeduxwGEuuln3RAUX1DKm2Z7RtJEzuWISBWv2Pe7773a/bZLHfS22eCbwDB7ksUrXWf
	 Lr5x5Tj0ebJ6rmJIHdcgZfZXYJxkrGGkrvmC67v9SEiQZzJu1hlh9hDphEnqznVpTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzZw8g+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37566606A32F
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzZw8g+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7759E1F0092B;
	Fri, 11 Dec 2026 12:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992839;
	bh=jfXQsl9/9l9fwkSM1BkZik+itJTEs1MmUmKs/576fiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jzZw8g+yVAA1sOjnsa2AX7/aUdgthpEEtfhlt8zlnfJzr/e8mKawmUbrh5UyzmDmz
	 yY407V0uuA+tFpkWemQgaRX0GvVY3rOWmYiq3xPHA0j8eeuwDQ+Nd+B89mPXwaJZql
	 4AOht0jMWkft+UvAVp0v6qUiVf6fo3pJndBvmT56H8hNclZvmjhQQ3NusaEpAY7wmv
	 YnpfaLELUttL51sBtYDho5TTEK6WJqaGSUh/0/loaClBDtCQpAQLRMLn0w2MAJl6P7
	 x13Y/wEbl85hP4P0CRDpadVgvx3pfnkeTGRcHyseurfNyAw8NzCsfFpHHQKinnzBRS
	 urIsZqpr+VeRQ==
Message-ID: <sashiko-outbox-263415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] crypto: dh - add shared DH public key range
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "Zhiqi Song" <songzhiqi1@huawei.com>, "Longfang
 Liu" <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org
In-Reply-To: <20261211123131.1396122-2-rc4d5a@protonmail.com>
References: <20261211123131.1396122-1-rc4d5a@protonmail.com>
 <20261211123131.1396122-2-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 12:40:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: dh: crypto_dh_pubkey_in_range() mutates y, forcing
  caller copies
--

commit 49968dde88b19c4ff09cb506a5f6eb9f667e3ec3
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: dh - add shared DH public key range check

This commit adds crypto_dh_pubkey_in_range() to validate that a big-endian
DH public value satisfies 2 <=3D y <=3D p - 2 per SP800-56A rev3 5.6.2.3.2.

> diff --git a/crypto/dh_helper.c b/crypto/dh_helper.c
> index 2d499879328b7..3f53af7ca4d58 100644
> --- a/crypto/dh_helper.c
> +++ b/crypto/dh_helper.c
> @@ -91,6 +91,50 @@ int __crypto_dh_decode_key(const char *buf, unsigned i=
nt len, struct dh *params)

[ ... ]

> +bool crypto_dh_pubkey_in_range(u8 *y, const u8 *p, unsigned int p_size)
> +{

[ ... ]

> +	/* y <=3D p - 2 iff y + 1 < p. */
> +	for (i =3D p_size; i-- > 0;) {
> +		if (++y[i]) {
> +			overflowed =3D false;
> +			break;
> +		}
> +	}
> +
> +	if (overflowed)
> +		return false;
> +
> +	return memcmp(y, p, p_size) < 0;
> +}
> +EXPORT_SYMBOL_GPL(crypto_dh_pubkey_in_range);

[Severity: Low]
Can crypto_dh_pubkey_in_range() take const u8 *y instead of mutating y in
place?

DH backends still need the unmodified peer public key y afterward to compute
the shared secret.  Because ++y[i] overwrites y, drivers like QAT
(qat_dh_compute_value()) and HPRE (hpre_prepare_dma_buf()) cannot validate
their existing buffers in place and must allocate and copy a scratch buffer.

Checking y <=3D p - 2 read-only avoids mutating y or needing scratch space:
scan from the most significant byte to the least for the first index i where
y[i] !=3D p[i], accept if p[i] - y[i] > 1, and when p[i] - y[i] =3D=3D 1 ac=
cept if
any trailing byte j > i has p[j] !=3D 0 || y[j] !=3D 0xff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123131.1396=
122-1-rc4d5a@protonmail.com?part=3D1
