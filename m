Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867702;
	b=sg6Hm6SpjIUuv1TDd130YoQ94U0H9SDCs3WZ89lsh1ueIG8HH8CeF8QTGkV51l9UrDI0
	 nTBpCmNqYo8shj/iw5/vOoOmruHGisPTO3imYZUQF2px2Z29xKu1cn8EiIAe62Qz14knw
	 mjGWJ5gpDv7EaQ1MhDgn/1DdZRY9KOnnCmYFq4t/OvzNycw/VGUfYStwoZ62sXI5gC8Lz
	 dqjyQmTn5UaItXi/eviHkhTLLAX/Cxs6gLwELcwyrhPH2e4wjMi4yslFsmt/o9BAE8ETI
	 60tEXg3k8C91kwfL+c6iSJ5QBFGwAgW0c/fnEpwCKSxnOQW7qgNJnUphlsE2tz4p47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZvQHBqXuoA6CqdDgehUuJdpyGM7BgtHRJhSKmE6mI9c=;
	b=eJ+1UAZGLPmJAcv4Fzq4N33Plo72vdO/Kwm8LG3HqXcTPD0uyyenmMN8PSsV3CxTa91v
	 CsHv7IgLpZKj0jFYV7gysVxCDf8K6X+RP+8SNjDi232BhAVr/Q+tfJL89cCJ+MRnPViRt
	 637GQyCTyA2sDOtF5YXpbyxEm/IPcha5xKaM/9BwZ0RHK1yAkgZ1RWiI+BniQiwMUmxLl
	 hIy1wKrs+mYsKH3K+T2U2cZBO7IwPhmWKdk1s8twpzqgY7X5NiEH2AsYcWv0ScGe3s7Xo
	 r6Lkyq0A3n0rIDnLccb8opZkkYOMFjeH1H5tmd4+gwIXEkDpBAc5t/8+Xa6OyDPnIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiDNB+jg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B874606A31A;
	Thu, 10 Dec 2026 01:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiDNB+jg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AB61F00936;
	Thu, 10 Dec 2026 01:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867702;
	bh=ZvQHBqXuoA6CqdDgehUuJdpyGM7BgtHRJhSKmE6mI9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiDNB+jgYVcKRbEC1mrN8Eyq3l+MW+TK4UafqKjpzf5300s93P2ptzXU4ODZ/y9dW
	 0IT3kycRbWAReyibBCJR90q0hDrJcq88tawBXJvFdU38akESgHoO7N/rXobHHpcYUH
	 sHQu+KdDQcAMVpGgJsYxQxoogBhED7n47Al2MEyC9E354EVnp6ZMIlCcILgm4iDliU
	 wtaTXckJ1yh5a2lSbXW9nEXO+aefUz5/xdrh8be8Z0bqhoNlDbRUC95JBsVwuJtMYZ
	 s/sxmmbxbYCiX8EHly2CSdqGGc0CRH8QAjlbjD3dDjgsJzuIB1r1BnrIyP33gRPdl1
	 NGXL49YL7xO2Q==
Message-ID: <sashiko-outbox-259975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] crypto: af_alg: Require Read permission for keys
 used by hashes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, davem@davemloft.net
Cc: dhowells@redhat.com, jarkko@kernel.org, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261210013316.3475918-2-jamesburton@meta.com>
References: <20261210013316.3475918-1-jamesburton@meta.com>
 <20261210013316.3475918-2-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 01:55:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] crypto: af_alg: outdated ALG_SET_KEY_BY_KEY_SERIAL docs in
  userspace-if.rst
- [Low] crypto: af_alg: hash sockets change unsupported key errno to
  EOPNOTSUPP
--

commit 9de68b0ef142ee2cf699d5e7bff9cff82194935f
Author: James Burton <jamesburton@meta.com>

crypto: af_alg: Require Read permission for keys used by hashes

This commit updates alg_setkey_by_key_serial() to require KEY_NEED_READ
permission and allow only user keys when setting a key by serial on
AF_ALG hash sockets.

> diff --git a/crypto/af_alg.c b/crypto/af_alg.c
> index 097e20abc9871..b8c258abec926 100644
> --- a/crypto/af_alg.c
> +++ b/crypto/af_alg.c

[ ... ]

> @@ -356,14 +357,20 @@ static int alg_setkey_by_key_serial(struct alg_sock=
 *ask, sockptr_t optval,
>  	if (copy_from_sockptr(&serial, optval, optlen))
>  		return -EFAULT;
> =20
> -	key =3D lookup_key(serial);
> +	if (!strcmp(type->name, "hash"))
> +		need_perm =3D KEY_NEED_READ;

[Severity: Low]
Should Documentation/crypto/userspace-if.rst be updated to reflect the
hash socket restrictions?

The message digest section directs callers to ALG_SET_KEY_BY_KEY_SERIAL,
and the setsockopt description still states unconditionally that it
requires KEY_(POS|USR|GRP|OTH)_SEARCH permission and supports user,
logon, encrypted, and trusted keys.

> +
> +	key =3D lookup_key(serial, need_perm);
>  	if (IS_ERR(key))
>  		return PTR_ERR(key);
> =20
>  	down_read(&key->sem);
> =20
>  	ret =3D ERR_PTR(-ENOPROTOOPT);
> -	if (!strcmp(key->type->name, "user") ||
> +	if (!strcmp(type->name, "hash") &&
> +	    strcmp(key->type->name, "user")) {
> +		ret =3D ERR_PTR(-EOPNOTSUPP);
> +	} else if (!strcmp(key->type->name, "user") ||
>  	    !strcmp(key->type->name, "logon")) {

[Severity: Low]
Is this change from -ENOPROTOOPT to -EOPNOTSUPP intentional for key types
that were already unsupported?

Previously, passing an unsupported key type such as a keyring key
returned -ENOPROTOOPT on all AF_ALG socket types.  Because keyring keys
grant KEY_POS_READ by default, lookup_key() succeeds and hash sockets now
return -EOPNOTSUPP while skcipher, aead, and rng sockets still return
-ENOPROTOOPT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210013316.3475=
918-1-jamesburton@meta.com?part=3D1
