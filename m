Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111389;
	b=wEvYdjp+LWiCIWpc1tnh0q3EiZnVSlAHDycfbatPAlKgk2cR0CqXQ5a5NEuZI8SRODtA
	 5FPqIcIBCM2QeiKE0Lws/GPggC0P8JByZcOdn363Q5duIQKu7DD9NjEYEM0Z3LMIR9HQq
	 fzV0S1aRH4ocl71g+Q7zNlX3MOPvfeiDWzzJdT4OrmVHWSqf8qK2iSsZwt2AVKUbRKyMV
	 7jn7JtXYgoAeFkZJej0b0DkWoso8xDE+E7Z9G2daLVs6tULt2VoAow3TH+Iz9FrrcZXK7
	 rGbQC4xb3LHAAWbRUifwr9aaswC1vHsK+9nLlVIu2gNm65WHWnAB3PEbKZE5tb7gHug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=coL8/4BEpUsJIIYR5PRUaKslbZMYGNMIFQZlLhpPe3E=;
	b=KM6HRMrqpAFFWe6Im+sEtNLrGyR7xVUItA6bXdPn2nn3lrVedhI085CCxXtzoFKiqjfd
	 qIfs7auPw70zou/i7toYfjAIg2CtRUdD0w4OPUPI0tKaoqkpdWAjug9wYwVPn/KWOOqBc
	 G4/AqwqEMF6uVYvfC8EX7rTeQVJ+2zdx9fHLSOqOz+ub/mPIXKv4fbTbmGYsq7GVwHkBB
	 ryWzDUhh94f2avmZB1aj+UwkY/aeyWTHqN10FHVd9QkMX1rsgVAjqpFIhQtmJyNEeotcB
	 zONZeDHSsrWgm61bDJGNCcVGKXp1aO+QOIFulfr+xZlv7kZIPhT3kcfCkHJlcmHvpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nR2kha6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1310F606A31A;
	Sat, 12 Dec 2026 21:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nR2kha6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6DD1F00936;
	Sat, 12 Dec 2026 21:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111388;
	bh=coL8/4BEpUsJIIYR5PRUaKslbZMYGNMIFQZlLhpPe3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nR2kha6sZ+hweB9ykGArhHAZPFOClOrWLX23CN+4TfLTyoVcI0rPpqvNInaWLfPfi
	 uWEgw001hFru1n4AsmucKv2TB4PYHS19ujVzPtB0tUOprl9q1NswgX5W6QBYC+llCH
	 6nwKQm7Fa5Pt4b29tTWphWb8Hz1bt4DoMhHfg+RZoJuB6WnO6sjCtvervk0Mb9SBYz
	 cofCJ57QWhdQjx8m5TZ6bARWwRJc1QMTEwyH7opiAMMmdpbSGf9eziR38UUQOh51xF
	 OhroChZXzYzgCQt8SPnzCn17J7nZrqiTeolx5CnlmGTAnjn4g+GlfL++rP0L1QTxT3
	 ZtEQ0tw7/Z3Hw==
Message-ID: <sashiko-outbox-266031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "David
 Howells" <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "Ignat Korchagin" <ignat@linux.win>, "James
 Morris" <jmorris@namei.org>, "Lukas Wunner" <lukas@wunner.de>,
 =?utf-8?b?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Eric Biggers" <ebiggers@kernel.org>
In-Reply-To: <20261212212049.3904104-1-jarkko@kernel.org>
References: <20261212212049.3904104-1-jarkko@kernel.org>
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
Date: Sat, 12 Dec 2026 21:36:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KEYS: commit message misnames Kconfig symbols and inverts
  dependencies
- [Low] KEYS: asymmetric pkey code and CRYPTO_AKCIPHER stay built when
  disabled
--

commit a06f07a260e090d4457dc708b0d8f46a8eff4e18
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: keyctl: Introduce optional CONFIG_ASYMMETRIC_KEY_PKEY

This commit introduces CONFIG_KEYCTL_PKEY and CONFIG_ASYMMETRIC_KEY_PKEY to
make userspace keyctl() public-key operations on asymmetric keys opt-in,
while letting the Turris signing key drivers select CONFIG_KEYCTL_PKEY
directly.

> For the sake of reduced attack surface, make CONFIG_ASYMMETRIC_KEY depend
> on opt-in CONFIG_ASYMMETRIC_KEY_PKEY, which exposes the public key
> operations for the asymmetric keys.
>
> Updates on affected subsystems:
>
> 1. Turris Omnia and MOX drivers depend now on CONFIG_KEY_PKEY, which
>    exposes only the public key operations.
> 2. PKCS#8 private key parser depends on CONFIG_ASYMMETRIC_KEY_PKEY, which
>    selects CONFIG_KEY_PKEY.

[Severity: Low]
Do the Kconfig symbol names and dependency directions in the commit message
match the patch?

CONFIG_ASYMMETRIC_KEY should be CONFIG_ASYMMETRIC_KEY_TYPE, and
ASYMMETRIC_KEY_PKEY depends on it rather than the other way around.
CONFIG_KEY_PKEY should be CONFIG_KEYCTL_PKEY, and the Turris drivers select
it via TURRIS_SIGNING_KEY instead of depending on it.

[ ... ]

> diff --git a/crypto/asymmetric_keys/asymmetric_type.c b/crypto/asymmetric=
_keys/asymmetric_type.c
> index 16a7ae16593c9..955e76d8787da 100644
> --- a/crypto/asymmetric_keys/asymmetric_type.c
> +++ b/crypto/asymmetric_keys/asymmetric_type.c

[ ... ]

> @@ -614,9 +616,11 @@ struct key_type key_type_asymmetric =3D {
>  	.destroy		=3D asymmetric_key_destroy,
>  	.describe		=3D asymmetric_key_describe,
>  	.lookup_restriction	=3D asymmetric_lookup_restriction,
> +#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
>  	.asym_query		=3D query_asymmetric_key,
>  	.asym_eds_op		=3D asymmetric_key_eds_op,
>  	.asym_verify_signature	=3D asymmetric_key_verify_signature,
> +#endif
>  };

[Severity: Low]
Should query_asymmetric_key(), software_key_query(), software_key_eds_op(),
and the CRYPTO_AKCIPHER dependency also be gated on
CONFIG_ASYMMETRIC_KEY_PKEY?

With key_type_asymmetric's .asym_query and .asym_eds_op hooks compiled out,
query_asymmetric_key() in signature.c and software_key_query() and
software_key_eds_op() in public_key.c have no remaining in-tree callers
when CONFIG_ASYMMETRIC_KEY_PKEY=3Dn.

Because public_key_verify_signature() uses crypto_sig rather than
crypto_akcipher, ASYMMETRIC_PUBLIC_KEY_SUBTYPE in
crypto/asymmetric_keys/Kconfig also continues to select CRYPTO_AKCIPHER
unnecessarily.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212212049.3904=
104-1-jarkko@kernel.org?part=3D1
