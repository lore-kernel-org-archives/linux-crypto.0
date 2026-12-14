Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280114;
	b=HndCElxQCod76KNYKiKI9sbu8twNtpIIIY3EgY2SwnLfVbaSwgL5UDL27kfnN6DyLW1E
	 R41XP4XIFxAPVYv7IoBDgAweWNtrAV7FllBWrXI1u68HJ7coVEwf/H4tkVkefsCTjVUCE
	 QJEBPLMDCB/NCfCCiehlLP/t++TxizocTYe1wTGC24gxe95P35lprtNdWLGwQnohFRcne
	 89vnyyT3I0ZHX19JD+a0z1kJlVQzixbmCwzq2FuipUP0mpkffbGY7U5wBKFMAie1LlXDt
	 hBoZO01yFfcfFU8JyGoDB8bRYFn05w/lafn4iu0SHce9IZxeN9mVs6x5UDKgpaz8LIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P7AMH9kk6UxXBY5plh5LU7KO8hi97/s57Aq0u+QO5F8=;
	b=yGBkXRSyagfop6HV58nZ8cKqjeutdb9LxzhMxS+AyTLuda8jLnWG8M1R6AEUsdyQO/zo
	 NRTFyX+g4jsPtpPlIbU6xTsvUUVj31FTk6aT2EORvWdYFJbiNkJZNwPDvAn5ppqu/ss8U
	 kRxnjqYFeTe+Lo2yEI+tKVrI1yBzV1L1jrSBg2VlE/TJ2n04IDBPuYAEhkQUBMyDfN/m0
	 BiOvG6o6l/FM5WE0fpCUwvVzTTXsE+CdWmdxCLuq6TIo2ON6r1tuZ3aWeUVyGgac9bIIl
	 FbqtYIFJ2tPI9FU/ijGKLN5njrS+eSfASkVcZFnWp+Gwz159Sh7fi01sXQS5onDV7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbqSA1bA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 565DF606A33C;
	Mon, 14 Dec 2026 20:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbqSA1bA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 607631F00936;
	Mon, 14 Dec 2026 20:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280113;
	bh=P7AMH9kk6UxXBY5plh5LU7KO8hi97/s57Aq0u+QO5F8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LbqSA1bAApU1pVbLGMHCJ7TIFzwGoMJP40Q1/k0YEegS8lFUZN2plwRwbR/QMS7UZ
	 uAqJ6ZFEVvCx0wqWGbBesGIBUxui9ZJa0a+bhG0rKLQ7rGhps+eQkLMQRt43L580xu
	 6u0E8T9fMM6YOzANGNg/s4hNiMqbqGu9M/Cl/zdHOLL5wYADc8972N398DHz4PAoR9
	 QFPzhv/hXycY5hAcGkmkfzq/u6xVltDrBZvjbK1nijzBfLz4hx65U5o9268ZwXk7Xx
	 ty7Sfa72vENRMSXOBD0ZUka029vLiEzCNTFSQ7pR5G6mzyFfam11kSoIuN8QaniHVx
	 dwnUllmOLHO1g==
Date: Mon, 14 Dec 2026 22:28:30 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>, keyrings@vger.kernel.org,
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
Message-ID: <ayBRbqb_k8bGXZ9M@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
 <ax-9I9cPMVvCongk@wunner.de>
 <ax_QxYVfp_QHNDsK@kernel.org>
 <ax_gwCCvOy5kjH6m@kernel.org>
 <ax_hkSfSC88nnMyL@kernel.org>
 <20261214194105.GB39885@google.com>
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
In-Reply-To: <20261214194105.GB39885@google.com>

On Mon, Dec 14, 2026 at 07:41:05PM +0000, Eric Biggers wrote:
> On Mon, Dec 14, 2026 at 02:31:13PM +0200, Jarkko Sakkinen wrote:
> > > One possibility:
> > > 
> > > 1. A kernel-command line option for asymmetric pkey operations.
> > >    This would be default off.
> > > 2. Invert the current kconfig option as default on.
> > > 
> > > We are not living a perfect world so I just throw this, and see what
> > > you think of it (non-opionated take).
> > 
> > I mean this would great for e.g., kernel bugzilla.
> > 
> > Being too far-ended with this might cause problems and unnecessary
> > stress and pressure.
> 
> I recommend proceeding with the current patch.  Backwards compatibility
> for 'make olddefconfig' is "nice to have" but never guaranteed, and we
> shouldn't let it get in the way of fixing a bad default like this.
> Distros will see the new option and decide whether to enable it or not,
> like any other new option.  The help text explicitly mentions iwd needs
> it, so it should be clear.
> 
> Having to start providing a command-line option to enable iwd support
> would actually be more disruptive, as then distros supporting iwd would
> have to start adding that option to their kernel-command line, as
> opposed to simply changing their kconfig which is a thing they are used
> to doing.
> 
> What I would suggest though is to follow-up with hardening similar to
> what AF_ALG has now.  This case is actually easier than AF_ALG, since
> the only real user of KEYCTL_PKEY_* is iwd which has CAP_NET_ADMIN in
> the initial user namespace.  So the kernel could make KEYCTL_PKEY_*
> require CAP_NET_ADMIN in the initial user namespace by default, which
> could be controlled by a keyctl_pkey_restrict sysctl.

Hey, I like this idea, thanks for the suggestion.

> 
> - Eric

Br, Jarkko
