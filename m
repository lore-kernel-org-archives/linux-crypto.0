Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100638;
	b=nPRi4Ktkqivoh+m92/BmAxWPM1hoveO3ATBLcDOjfYfrBb13RmDQaKjk/yjCjGc4Ys+6
	 xM5VxRFSCBHzzcucCMs9VCcs6gDJOSA+k6fiSwsAr5m8QPJLmav+QMN6Jiz9qPbviqr6F
	 pJbJMe2MAEzdDNxhq71zmDDcgg0Rbw/O5kQs6Ld30/wIF3+fQWWm1ADKBTHm8Y34Akrva
	 +dbrLk8HyP21h1bVWgMLZDTY2K7HHJCautpiDIq9CuGWdJ6FUCsEGB4ot8nd/b10vdGCS
	 6KQB5jhirL1mafm62GL+zM8bxH/00yfNUlrkkbqKmgNWiNy0HbsMxu2FjvZYXaG69sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gapfOn6VAwyC/q+LoUaTQMTp2KMY8w3j17lFkQ0bzyI=;
	b=ySy+Cbd5RXHOafi1h5CiHMJwrT2SVPTeuusZcX9BXjCzq4xbcmO3GE1hLEzqrtJCIK/M
	 zJtu0/253rbPjtiBrvn1hmGu+Fk37CrF7iAD2CTdtegCX1ufM88rOhSjIkIAmXExXml/F
	 D5KHY1wRMSMqwOqdnchbKtKJpgswP4v79YPnB8qkwGZmW7CSCp8Mml3W/PQtXvVTR0dYc
	 lFC5Rs+k33EElW/hDsfAJGn/mWqHwBjVs59UFINNGLvD8lRlsSPMq9D26PioNITH41w42
	 8p1aWsJ7bJMFReh9K0s0z5dvhs7GkEe1kDN8nEscBIxVHTaE+9HhuxKfxHTbiEfN/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5gqVDAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0BBCF606A31A;
	Sat, 12 Dec 2026 18:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5gqVDAs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1FB481F00936;
	Sat, 12 Dec 2026 18:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100637;
	bh=gapfOn6VAwyC/q+LoUaTQMTp2KMY8w3j17lFkQ0bzyI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E5gqVDAsdebDi5Lx753SP1+u72Y0XJpACH66BRZ+BBlsiNr2kUzdRbSWyiWn+U8G1
	 ROH502RE7HhY1LkI4D/CX2Wjb216oTuBJ+ZzCm8LgyPoLCZhZOo8inkFjsdBUG6+jS
	 28Wf2o9RmMEMfchZb6cRKg1kUF1MHsaSyPjVhOHKvSqMaMrnkMP4DIfYtmmGeNA2gu
	 iGaZ2uueTAz/2mNBVUkPf5kJ2f1GIZFV6YPBuf0zyyKZyvmztyf1yT8zyKe3x0VoF5
	 qIltaGv5y150+KoPFqAb1ZmI3N72OMzEdWNzbqmA8a9Ubhs4SfE7WQXBCwAzhxlCcH
	 HP2lMgpdE6PSg==
Date: Sat, 12 Dec 2026 20:34:23 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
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
Message-ID: <ax2Tr9vLTdfd6g5z@kernel.org>
References: <20261211181216.963169-1-jarkko@kernel.org>
 <20261212061016.GC15794@sol>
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
In-Reply-To: <20261212061016.GC15794@sol>

On Fri, Dec 11, 2026 at 10:10:16PM -0800, Eric Biggers wrote:
> On Fri, Dec 11, 2026 at 08:12:16PM +0200, Jarkko Sakkinen wrote:
> > Turris Omnia routers can have an ECDSA-P256 key burned into MCU's flash.
> > The private key has been by the physical construction made  unreadable by
> > the CPU. The board provides operations for signing and public key retrieval
> > through I2C bus, which are in turn enabled by Turris Omnia MCU driver to be
> > keyctl accessible.
> > 
> > Asymmetric keys and Turris Omnia MCU driver have kconfig-tie only for the
> > sake of providing keyctl pkey operations but have otherwise very little to
> > do with each other. Therefore, it makes sense cut this tie with a kconfig
> > flag, to which both subsystems can then depend on.
> > 
> > Introduce a hidden kconfig flag CONFIG_KEYCTL_PKEY controlling the
> > inclusion of public key operations:
> > 
> > 	-obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
> > 	+obj-$(CONFIG_KEYCTL_PKEY) += keyctl_pkey.o
> > 
> > Introduce also a kconfig flag CONFIG_ASYMMETRIC_KEY_PKEY, which gates
> > keyctl pkey operations from asymmetric keys, and is off-by-default.
> > 
> > On the other side, CONFIG_TURRIS_SIGNING_KEY selects CONFIG_KEYCTL_KEY
> > i.e., it'll be on-by-default.
> 
> This really buries the lede: the important thing is in the fourth
> paragraph.  Maybe mention that first, then only the obscure Turris Omnia
> router stuff afterwards.

Sorry, I'll cut off that cruft and reorder, I wanted to know what it
does with keys, as I own one, which caused this weird emphasis.

> 
> It would also be worth mentioning in the commit message that the new
> CONFIG_ASYMMETRIC_KEY_PKEY is intentionally off by default, to reduce
> attack surface and to follow the best practice of defaulting features to
> off; and that kernels that support iwd will need to turn it on for now.
> 
> Actually it would be helpful to mention iwd explicitly in the kconfig
> help text as well, as it's the only notable user of the KEYCTL_PKEY
> UAPIs...

OK I'd put emphasis to ASYMMETRIC_KEY_PKEY over KEYCTL_PKEY; other
than sounds fine.


> 
> PKCS8_PRIVATE_KEY_PARSER should depend on ASYMMETRIC_KEY_PKEY, as
> Sashiko mentioned.
> 
> asymmetric_key_eds_op() could just be made a static function.
> 
> Anyway, at a high level this looks good.

Good, thanks.

> 
> - Eric

Br, Jarkko
