Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251268;
	b=a/zaIqFVYWYs6D/A4t29123eG2jYNXh4gug7FpaIB+aQlhrksbLEHCzVVW+eeXSiDRDz
	 DkOxjh92Ejr/mJVcFhW/OWwSp9iy551dFvyKPnFzApR2LiAsCtvXu60bAIST/A3IwCYEE
	 lYIB5mw9YZRkwkjn0CR7MYiLWsJ5PGZ6dPotQtTuPoJWhoFv8UPBs9D7RvcV9fO2ZrGCC
	 ppLOOkMiKTWLj8gpJ4wolUTZoPHX8TXhgdTQOLCwWE03FBOy4FaOewR8Jk0PKfNU67ezB
	 lZ5hUcocAdb32kOsuM+AeiqsHfxH0tGOjbr0uQR/wOF5k0/7v+/aNqh28Q+a8sOqLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251268;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aBennC1F6K83vhO9Gv9RwUgFmuak37ht5x9CqVDF3/A=;
	b=n3FiVF4GVZdFchTUbRLndPjhc/l26pgBOaf2BOR1ksn67RoIGpEfDLe/b2mRKBB5nnuS
	 QCiEf2hlELD89m9CH2XbxTnTdGSkFWDbvZX+AGryyE90kZ7ACL1v+T3CN1oYqd+IVygfb
	 UwAezoo3rYCWM0sVKD7PPGnyeBOaQZrAxbi6FgCE46G5DJTUjiX9sX5CbQGL30Q+TbSp8
	 sy7gJ8+krR1jSn2fNoVnS1Q2DtwWWCdoWRtjVKCfC2abkGxHJZSMv3RvGI/gxV1D+MhA1
	 mVMZcKLZAwi7UD2oKVZtfQ/C5GL1/Hrmqs3m75pehF9tW4oP5It8oGUY4sOgg4PSsmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHQQ7dh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A353B606A31D;
	Mon, 14 Dec 2026 12:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHQQ7dh4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AD4B21F00936;
	Mon, 14 Dec 2026 12:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251268;
	bh=aBennC1F6K83vhO9Gv9RwUgFmuak37ht5x9CqVDF3/A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHQQ7dh43cX6FqsWRw7nVmgLckoE0Vb6H5c9Ehpt+QyQnOx8Gu+6Shfo4j3yawQJZ
	 ax2diGWV3n0Uvu34SvgdSmXduT9r39kzMMHStkQ0goWJ7TGuCA7CTHURd2R4owP/90
	 1F+Kb95+9fAu9EeeKFqjo1PDpJrn73JPPIlUiM9kj3gc7oh63vqerWjtFBIpd7Qs1f
	 CuoOpTAp2s+McWv1AZCPKmwi+ZooogFK2cFwjhYsIiRyKuWc8NiakFDVM+21sYvVIW
	 R2CxMLNrZTTSdbulC+Ir/Ft6FvejtQi7Wd6rKrdK4P4o5rt1oAvnAqGq2rnG2OdBxh
	 Ea9WvzdT99dMg==
Date: Mon, 14 Dec 2026 14:27:44 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax_gwCCvOy5kjH6m@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
 <ax-9I9cPMVvCongk@wunner.de>
 <ax_QxYVfp_QHNDsK@kernel.org>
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
In-Reply-To: <ax_QxYVfp_QHNDsK@kernel.org>

On Mon, Dec 14, 2026 at 01:19:37PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 14, 2026 at 10:55:47AM +0100, Lukas Wunner wrote:
> > On Sun, Dec 13, 2026 at 07:25:00PM -0800, Eric Biggers wrote:
> > > TURRIS_SIGNING_KEY is a separate key type that doesn't use
> > > ASYMMETRIC_KEY_TYPE or ASYMMETRIC_PUBLIC_KEY_SUBTYPE.  So, KEYCTL_PKEY
> > > can't depend on or select ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> > > 
> > > Also, enabling TURRIS_SIGNING_KEY shouldn't silently enable asymmetric
> > > keyctl() operations or CRYPTO_AKCIPHER.
> > > 
> > > Having a hidden KEYCTL_PKEY symbol selected by each provider, as this
> > > patch does, is the right design here.
> > 
> > Understood, thanks for the explanation.
> > 
> > Aside from splitting out the cleanups, this is
> > Reviewed-by: Lukas Wunner <lukas@wunner.de>
> > 
> > The patch may cause breakage for iwd users who don't know that they need
> > to enable an extra Kconfig item now.  I'm not sure if that's okay.
> 
> Thank you, I'll let this rest for a while and think about how to
> do this properly.

One possibility:

1. A kernel-command line option for asymmetric pkey operations.
   This would be default off.
2. Invert the current kconfig option as default on.

We are not living a perfect world so I just throw this, and see what
you think of it (non-opionated take).

Br, Jarkko
