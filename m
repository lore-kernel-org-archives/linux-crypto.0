Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919664;
	b=juCIOvLLDH3LiCqx6IFCgzxC25sQZVnWOSxXkZWmwUgpVASWrOEuHE1UdO7zHo5ft8+/
	 gFnXymJfWnCwW1NrVOK7mfwVDQTNe/t5t4aH+dcz8OzKvAweQN0QOzedj22WpHcGwNYM6
	 GGXL8Mj7HYURKe3xomi6GizqLo3EFX+I0I74NsiVmIoVAPPzXANgiSOWWuJiFeLiUcm0a
	 DDOYR8ETNwHHAj8XpG+GKl8DPznWH/jolyNqyTunVijKVmNOMbiOBoKCAwKtB/LD+KS8o
	 TdHpyPPX/OnwmUmqQv+8qxgvl6PK5eN/VkH7fjreB6K2NjVMkTDd26I0pRcVBgLDzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3TI/kSwlAyboVPbqSeQhn5G7WLYgfwDp4UXEthq1fHU=;
	b=f+624vHkoNmjGAnfz98mg/ZDV/OYZCg97ylMMrTVykZo46Cf7I+JJ2LHHKUDpo7Jg1Dk
	 8F97q//+DQfVXuXhIM3EJkADddvXGg59DueswiVi4bf0nb2UcyY6IDrxcj0pxzVmYtP/V
	 yAT5d1/DDSazCLHOBPX5xSl7dXddaWQlXYPgriQjNVrc4tiVRHHww2oz6Z5h7OrFwmoYA
	 xRrpo9e1M4/KpUhDnn1yec2xwbaPuoPLNXClUOSTYUmH4i2iVfwFlIr135PVkhGZFMGGr
	 XWNIJDCJYy94Wdz155RllJ28aeDzMk+X7rzYSH1DxVIBnDnDtU9PcTVKMv5cQ50rhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL0fyjKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C660606A31A;
	Thu, 10 Dec 2026 16:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL0fyjKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D629A1F00936;
	Thu, 10 Dec 2026 16:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919664;
	bh=3TI/kSwlAyboVPbqSeQhn5G7WLYgfwDp4UXEthq1fHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IL0fyjKoDQ3HsfMRmdpJEA5/mSjWxkZHQqOdxXS0la9tUC/Q518hjlI9RMzP4Tvn8
	 Gi+g92PZjt3TAaNyhArnYXifyh9hovkHkJJUmbZc9yYbUWseyv52OcFMHIb9QAVeXQ
	 +YKqgwFwTrv3bfLpsrMK2ZOrIlkFq7Q/Nhd3CGnvm5E4s+mdYUlqMxhpP7SVmWQstT
	 861sjd5P394jm2s01BojQ9ZzjlPXDMuXZZTLGp9S5Ejlo6o4Y5g+eGDw6jE+dc27oW
	 XQmISYEa5i8Q9oKWTSWCfZZrLvEq0hjZ/vEZRtEeK1wEeaJHectNAVyx8OtDx7K/7d
	 qCUlpO7UJi7DQ==
Message-ID: <sashiko-outbox-261588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys
 used by hashes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Burton" <jamesburton@meta.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, davem@davemloft.net
Cc: dhowells@redhat.com, jarkko@kernel.org, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261210160103.2981813-2-jamesburton@meta.com>
References: <20261210160103.2981813-1-jamesburton@meta.com>
 <20261210160103.2981813-2-jamesburton@meta.com>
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
Date: Thu, 10 Dec 2026 16:21:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: af_alg: alg_setkey_by_key_serial() breaks MAC UAPI on
  hash sockets
--

commit 01ff1f121e81504651d54b3f451e45623aa2d94b
Author: James Burton <jamesburton@meta.com>

crypto: af_alg: Require Read permission for keys used by hashes

This patch changes alg_setkey_by_key_serial() so hash sockets require
Read permission and accept only user keys, while keeping Search
permission and all four key types for other socket types.  It also
updates Documentation/crypto/userspace-if.rst accordingly.

> diff --git a/crypto/af_alg.c b/crypto/af_alg.c
> index ab84c4488a15f..f1e94a35c468b 100644
> --- a/crypto/af_alg.c
> +++ b/crypto/af_alg.c

[ ... ]

> @@ -356,13 +357,20 @@ static int alg_setkey_by_key_serial(struct alg_sock=
 *ask, sockptr_t optval,
>  	if (copy_from_sockptr(&serial, optval, optlen))
>  		return -EFAULT;
> =20
> -	key =3D lookup_key(serial);
> +	if (!strcmp(type->name, "hash"))
> +		need_perm =3D KEY_NEED_READ;
> +
> +	key =3D lookup_key(serial, need_perm);
>  	if (IS_ERR(key))
>  		return PTR_ERR(key);
> =20
>  	down_read(&key->sem);
> =20
>  	ret =3D ERR_PTR(-ENOPROTOOPT);
> +	if (!strcmp(type->name, "hash") &&
> +	    strcmp(key->type->name, "user"))
> +		goto out;
> +
>  	if (!strcmp(key->type->name, "user") ||
>  	    !strcmp(key->type->name, "logon")) {

[Severity: High]
Does restricting all hash sockets here break the documented userspace ABI
for cryptographic MACs using ALG_SET_KEY_BY_KEY_SERIAL?

Commit 7984ceb134bf ("crypto: af_alg - Support symmetric encryption via
keyring keys") documented ALG_SET_KEY_BY_KEY_SERIAL for keyed digests
such as hmac(sha256) and cmac(aes) with Search permission and logon,
encrypted, and trusted keys.

Requiring KEY_NEED_READ and user keys makes setsockopt() fail with
-ENOPROTOOPT or -EACCES for those keys, with no userspace replacement
since logon keys cannot be read and encrypted or trusted keys only return
sealed blobs.

The only invertible keyed hashes are the non-cryptographic checksums
(crc32, crc32c, and xxhash64, all setting CRYPTO_ALG_OPTIONAL_KEY).
Under the default af_alg_restrict =3D 1, hash_allowlist in algif_hash.c
already excludes them, so this breaks allowlisted MACs with no gain.

When af_alg_restrict =3D 0 (or on kernels without it), keying the check on
type->name also leaves authenc, authencesn, and krb5enc AEAD sockets able
to wrap those checksums via crypto_grab_ahash() on the KEY_NEED_SEARCH
path.

Blocking invertible seed-keyed checksums at the algorithm level instead
of rejecting all hash sockets would prevent key disclosure without
breaking MAC callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210160103.2981=
813-1-jamesburton@meta.com?part=3D1
