Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013710;
	b=dKSr3bZGdIr4gWudTL+O2CByZ7qCqHgq8k7OJqwlxQvvXxhgY7kW8MUkKGteX8D4hxRW
	 4Wxfzel49H/QNSBdLhr/383wrTMET+Gqp+AiZIzgm5VDYSH/ihcVApj696MmE9KlpAzLL
	 XEVhvfphCtGo+IFYbUCSatXsBsGoaBx0wT3aF3G372UBZQEyZ/vn/Ee9xYT47788UlWV+
	 hB+tOTV/OzZByxj7IO5WHKiuycCGEO3UZ/CX45FHaeBV+VEZvWQTtG946nWDI4KofFG57
	 0LJqPrVcgM1cA1Veag9ltkEd+lg9KxAVKOX+nGXz/MUp7yuNHWbCzbH3sg4wC6AVeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3OW1WGeOba+06P4itYWN/01qsKsCZL+dAUYSXYpzpd0=;
	b=kUZfNx18hGIPp5zbFeyp28GcL3oTcjaE2EL7iEOPu2KRZW4UWsVQc/P7uXd9bwofPR5w
	 KDcgaZh59TfE1bT7h6Hax91qUw8tZ5CaVJjnv4eSMWx0vEXmisS3+EZ1273gER/FyZ4BZ
	 i6bYWX85sGVSzIE60R7M1vp6jDJ5MgeaRmYfqV/uJzqe61uhhr1bXZFVmTvUgHUOmZJPX
	 RjjWTYoWVyV55kb7MPQe1X/Ci7Xx2F00RiwyD8NbsZDi5+qz6XHwBQc3MMS9ZNgutTRsT
	 aOJi+vmMbVfsYm4nW1cRC76YeR0jHAoYrThahQZoF3NXEjwIdKk4T+9o0pQ307dCzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+WctzOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE1606A325;
	Fri, 11 Dec 2026 18:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+WctzOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919541F01562;
	Fri, 11 Dec 2026 18:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013710;
	bh=3OW1WGeOba+06P4itYWN/01qsKsCZL+dAUYSXYpzpd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y+WctzOeu5v+ROmD4O/nVah73NtQTh3uERtxuLco2U+nsnk6Ddd7OGlpMLCSpAdWU
	 RwTfi3bpijeUx25QWCG3vGvv2q9KWLdtTsJYi157hT7NgqUG9LKdgXaWG2ZcCGwZHe
	 xn0dRe/Q4R5FenbBFf+4IdtkBBJLQ57yNsjn12YF2irZVNmvn4TcUKzjxnviAdC/HA
	 pJDpIXBlVo0nAvZf8WfOWdVD3HOi4IFC+/Sj0txVNY32BsGSl0IR3ZWnzuDSUEwlyr
	 AKaRGbbO+iWqjJkgYYNTy38odKnLft2HLRgrX+GLN5BMinEa0kCZRexoPcjIpvVwBn
	 ONJUFd1SWtJDQ==
Message-ID: <sashiko-outbox-264291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KEYS: keyctl: Decouple public key operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "David
 Howells" <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "Ignat Korchagin" <ignat@linux.win>, "James
 Morris" <jmorris@namei.org>, "Lukas Wunner" <lukas@wunner.de>,
 =?utf-8?b?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Eric Biggers" <ebiggers@kernel.org>
In-Reply-To: <20261211181216.963169-1-jarkko@kernel.org>
References: <20261211181216.963169-1-jarkko@kernel.org>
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
Date: Fri, 11 Dec 2026 18:28:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: CONFIG_ASYMMETRIC_KEY_PKEY defaults to n, breaking
  existing configs
- [Medium] crypto: CONFIG_PKCS8_PRIVATE_KEY_PARSER lacks
  CONFIG_ASYMMETRIC_KEY_PKEY dep
- [Low] KEYS: commit message refers to CONFIG_KEYCTL_KEY instead of
  CONFIG_KEYCTL_PKEY
--

commit dc39e8d5313d2bae629d4ad68aa6a2aec273fce7
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: keyctl: Decouple public key operations

This commit introduces a hidden CONFIG_KEYCTL_PKEY option to decouple
keyctl public-key operations from CONFIG_ASYMMETRIC_KEY_TYPE, and adds a
new CONFIG_ASYMMETRIC_KEY_PKEY option to gate asymmetric keyctl pkey
operations separately from CONFIG_TURRIS_SIGNING_KEY.

> On the other side, CONFIG_TURRIS_SIGNING_KEY selects CONFIG_KEYCTL_KEY
> i.e., it'll be on-by-default.

[Severity: Low]
CONFIG_KEYCTL_KEY does not exist; this should be CONFIG_KEYCTL_PKEY to
match the Kconfig symbol introduced and selected in the diff.

[ ... ]

> diff --git a/crypto/asymmetric_keys/Kconfig b/crypto/asymmetric_keys/Kcon=
fig
> index ca2c11f82e32d..0afb5e01390ae 100644
> --- a/crypto/asymmetric_keys/Kconfig
> +++ b/crypto/asymmetric_keys/Kconfig
> @@ -10,6 +10,17 @@ menuconfig ASYMMETRIC_KEY_TYPE
> =20
>  if ASYMMETRIC_KEY_TYPE
> =20
> +config ASYMMETRIC_KEY_PKEY
> +	bool "Asymmetric key keyctl public-key operations"
> +	select KEYCTL_PKEY
> +	help
> +	  This option exposes keyctl public-key operations (query, encrypt,
> +	  decrypt, sign, and verify) on asymmetric keys to userspace.
> +	  In-kernel signature verification (such as module and kexec
> +	  verification) does not require this option.
> +
> +	  If you are unsure as to whether this is required, answer N.

[Severity: Medium]
Should CONFIG_ASYMMETRIC_KEY_PKEY default to y?

Without a default, existing configurations with CONFIG_ASYMMETRIC_KEY_TYPE=
=3Dy
silently disable userspace keyctl public-key operations (returning
-EOPNOTSUPP) and drop KEYCTL_CAPS0_PUBLIC_KEY on make olddefconfig,
breaking userspace consumers such as iwd and keyutils.

Adding "default y" preserves backwards compatibility for existing configs
while still keeping Turris configs decoupled and allowing users to opt out.

[Severity: Medium]
Should CONFIG_PKCS8_PRIVATE_KEY_PARSER depend on or select
CONFIG_ASYMMETRIC_KEY_PKEY?

pkcs8_key_preparse() sets key_is_private =3D true and leaves asym_key_ids as
NULL, so no in-kernel consumer can look up or use PKCS#8 private keys.
With CONFIG_ASYMMETRIC_KEY_PKEY=3Dn, add_key() still loads PKCS#8 keys, but
every keyctl(KEYCTL_PKEY_*) operation on them fails with -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211181216.9631=
69-1-jarkko@kernel.org?part=3D1
