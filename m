Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458255;
	b=ge2UHHcM4YYkp/eh980Oag4eR/ukedbSPSp52cHh2bPUvS+PwoI7k/UeBXlKf6BeDpt3
	 4yXXCvqLHCrVPwrazxP0D6m4U7tNv9rlv6relNItGRM5v/YQ89b8fKq0ltqzXBM+VQ8uM
	 KotY7Bea1zcm0r7+FVJeQJKcMhBfPEzLfIL9ztKPuxZaZ54r8S4YzzCJOLcqYpwwY9qBJ
	 wWASXCWWfTaCT0tQW+nXv2vAUuRY3JG/tVx9RPcrudq8iU8ZOUcdhsGNc5HHNsfbQMMt9
	 p1ULkKlBTN4eRYHJfKUrAZTov/h1bWAmzkx3x1BqSS2+X2t0FAdNMrYl1sehZVMbu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tTNEeObQXK1JaZGVoSFuCs8h/9BCbz0EvisRMLoNwWA=;
	b=kHKu62RZL/gyE+VOCmL9n9hDsC5qXHQAV/rmtQKxpRiQDtzLnGIEZcnguuh2XSd6FKio
	 U4E0/nzmYVMmoSGgX27taPtrfq8Y8TA/sapLTXX5CbHQMOTC9xF7VDJnwdR+xB+/ZAIXF
	 D94wnTVnfeda6yzKZsAOJ+FCZuNJnfZiJvnUncLoVi5MCBJr7Dzx3o7eMTxwumBf+61KX
	 jAEC6QpALLtQqdsEStbeTHCjfNzsvVSURt/KBPk7fozUBb1zBm/h4ei7fJDHNiwKXtO1h
	 kMLnEr1y8/bnY6d7KQWL4TH0Rhrp8VgWAgP54iGlKCE9wAP4sva8SRmzkdSFH6MkPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfiHqIlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6591606A339;
	Wed, 16 Dec 2026 21:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfiHqIlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246AC1F00936;
	Wed, 16 Dec 2026 21:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458254;
	bh=tTNEeObQXK1JaZGVoSFuCs8h/9BCbz0EvisRMLoNwWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfiHqIlYL4psNx4C8vUeOb0YUw8vdo1CaZ0LLcbfxEwp86v2r3hH/JBOEAtGu+HJz
	 2jlxT+W9c4yXoy87uEeAO+3g4B4xJ7OVd4mWeJ5VtMx/kcs3w2eL4KvRNMlz5Jzgfa
	 ZXcGGmoAcbwyGP6+nOB/rKRkNUfXHnnvMq1zwaunBEWn9v3eXvG0v1smeOxXQ/T+8K
	 DYc6YGWkmvB5M7u0QpUa/qj+05yNJFr4UbanxDrZ6yLwzlOQ7Wyl53RF0nBeEyIHAL
	 VaRLpuRYq5JC/4X0xBg0x4lQ2MopIPonpgBplAva542szLlNQ+DFxaOwuwQjfiHwvy
	 c+MjdGQnwGHlA==
Message-ID: <sashiko-outbox-274067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 31/37] KEYS: trusted: Size payloads for larger TPMKey
 policies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-32-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-32-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 21:57:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KEYS: trusted: separate __free() declaration and allocation in
  datablob_parse()
--

commit dc9df532d57bd80bf8ce29e013e82662fa95c2d3
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Size payloads for larger TPMKey policies

This commit dynamically sizes trusted key payloads to support larger
TPMKey policies up to 2048 bytes and 24 commands, allocates policy state
on demand, and shares payload setup between key creation and update.

> diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/tr=
usted-keys/trusted_core.c
> index 5603718526dbf..2e4c6fc3b1b27 100644
> --- a/security/keys/trusted-keys/trusted_core.c
> +++ b/security/keys/trusted-keys/trusted_core.c

[ ... ]

> -static int datablob_parse(char **datablob, struct trusted_key_payload *p)
> +static int datablob_parse(char **datablob, struct key *key,
> +			  const struct trusted_key_payload *old,
> +			  struct trusted_key_payload **payload)
>  {
>  	substring_t args[MAX_OPT_ARGS];
> -	long keylen;
> -	int ret =3D -EINVAL;
> -	int key_cmd;
> +	struct trusted_key_payload *p __free(kfree_sensitive) =3D NULL;
> +	unsigned int key_len =3D 0, blob_len =3D 0;
> +	unsigned int blob_size;
> +	int key_cmd, ret;
>  	char *c;

[ ... ]

> +	blob_size =3D old ? old->blob_size : max(blob_len, MAX_BLOB_SIZE);
> +	if (!old) {
> +		ret =3D key_payload_reserve(key, struct_size(p, blob, blob_size));
> +		if (ret)
> +			return ret;
> +	}
> +	p =3D kzalloc_flex(*p, blob, blob_size);
>  	if (!p)
> -		goto err;
> +		return -ENOMEM;

[Severity: Low]
This isn't a bug, but the Cleanup API convention is to define and initialize
__free() variables in a single statement rather than declaring them as NULL
at the top of the function.  Using struct_size_t(struct trusted_key_payload,
blob, blob_size) in key_payload_reserve() allows declaring and allocating p
together at the kzalloc_flex() call, matching data in trusted_set_payload().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D31
