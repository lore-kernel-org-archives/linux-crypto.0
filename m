Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055818;
	b=Lji0AFl+MlbEhLdJ2dF5DPgGmRrQh17xGfv2rDOOD7AXllw2WXdyJYbstqdkh0rS1Bub
	 HGdvTwJhw/eyBcNwF6VbIJkRCM6Jb1xmgKxphHRH8BaSsHw9FdaGmbGQoyGOsgpPB586+
	 gjUrQm5C54ggzWOx/KewmpHeyCK55tHvHztQOkDh/TRfACl7P0r8pgmNno7+XNEMAahiP
	 CQT0GXgCYqOb4lv0Zd2I6tMRplSaFDRrt93nz7M7yuUhgsV89yDUpwPF3fR6zt/q3bJ2b
	 ZPx7isIcLd4vYmPuahAzl4IIWOlDzq9T8+lWFb2GlZCsSDYHr4eK1i6+JFfvLPF4C8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GQRO4wS6oHZI2D5bEBG2pqjxeBrm0jQcsof56V1UD9g=;
	b=mrvJ0dwT3Fs3Cl3JFBRn7n+c9GyUNflrqhmusOaa0KK8lIwFJRVTnhhqKn2ad21tTSLF
	 fxrbFGRvghVXS0NK79FOpXpwUDugFxXm33xU04tHnNoa/zMzDxhedqefQYy5R0GCSfAgE
	 zOgwykNPajuZ128Mx+w6iqdDihmUzic2a4lt7keWzf5l9EXOHNMT/4BZtnSQNoqEEtMc2
	 d1PwLXA2u5bpXfvYLJP9The2XvYi2pTuAZIH8Syn2UwS81DCNq6wGZC6uuddj920sHOQC
	 poa6yFCbZV04FFCdAp0wSWhSTeBujpDhbcIAiuIFMurADCntynnxaUaSS+88SV6rQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAtfgiYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81965606A31A;
	Sat, 12 Dec 2026 06:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAtfgiYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01071F01564;
	Sat, 12 Dec 2026 06:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055818;
	bh=GQRO4wS6oHZI2D5bEBG2pqjxeBrm0jQcsof56V1UD9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mAtfgiYA+M9jP3ZaSC/+Kw/JvGr8o+DX+gyFIj6VrfNUIIWxP+CIBkKY4gh65Y/06
	 +ZK2MK0W3SMuRaSg+BOcIdmETLkrVbNBG/gqgzam5jQAMw3jVT3bKrCX5mw/UCPfGf
	 J1ZIqzo8bp59jxivdI9dqY0lznNrHaDdDjEDYilVxmDmiC6Ai9LX+W5CgRxKwo601j
	 i7vXVvPk5VeirG1kdeIg1NTjCiYz/cM3MnfuYNxUDCpFKubP2FBGfx2JUWLY91NO/E
	 3lV2MQLc7xFXn4BKBiEk7tN0QV6S/pu71Py+wfrboXYDjy55WDRmUu28rXDPe4yUaO
	 MGy6A1VahsXCw==
Date: Fri, 11 Dec 2026 22:10:16 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH] KEYS: keyctl: Decouple public key operations
Message-ID: <20261212061016.GC15794@sol>
References: <20261211181216.963169-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211181216.963169-1-jarkko@kernel.org>

On Fri, Dec 11, 2026 at 08:12:16PM +0200, Jarkko Sakkinen wrote:
> Turris Omnia routers can have an ECDSA-P256 key burned into MCU's flash.
> The private key has been by the physical construction made  unreadable by
> the CPU. The board provides operations for signing and public key retrieval
> through I2C bus, which are in turn enabled by Turris Omnia MCU driver to be
> keyctl accessible.
> 
> Asymmetric keys and Turris Omnia MCU driver have kconfig-tie only for the
> sake of providing keyctl pkey operations but have otherwise very little to
> do with each other. Therefore, it makes sense cut this tie with a kconfig
> flag, to which both subsystems can then depend on.
> 
> Introduce a hidden kconfig flag CONFIG_KEYCTL_PKEY controlling the
> inclusion of public key operations:
> 
> 	-obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
> 	+obj-$(CONFIG_KEYCTL_PKEY) += keyctl_pkey.o
> 
> Introduce also a kconfig flag CONFIG_ASYMMETRIC_KEY_PKEY, which gates
> keyctl pkey operations from asymmetric keys, and is off-by-default.
> 
> On the other side, CONFIG_TURRIS_SIGNING_KEY selects CONFIG_KEYCTL_KEY
> i.e., it'll be on-by-default.

This really buries the lede: the important thing is in the fourth
paragraph.  Maybe mention that first, then only the obscure Turris Omnia
router stuff afterwards.

It would also be worth mentioning in the commit message that the new
CONFIG_ASYMMETRIC_KEY_PKEY is intentionally off by default, to reduce
attack surface and to follow the best practice of defaulting features to
off; and that kernels that support iwd will need to turn it on for now.

Actually it would be helpful to mention iwd explicitly in the kconfig
help text as well, as it's the only notable user of the KEYCTL_PKEY
UAPIs...

PKCS8_PRIVATE_KEY_PARSER should depend on ASYMMETRIC_KEY_PKEY, as
Sashiko mentioned.

asymmetric_key_eds_op() could just be made a static function.

Anyway, at a high level this looks good.

- Eric
