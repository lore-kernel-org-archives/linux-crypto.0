Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277267;
	b=Lbgyj/qAqJ2agaE490nPFTSpvCyKOdVFQhwkRCp4OkjBSmY0s3bK1lN7dF7eVmu5t8QP
	 Ar42nWlBAX/JsNO/N5oY+xgfh+L3dDh75xfyEWsaZTEowgtFwejKfSF6U65RD+YXaSFYd
	 01ti/15XnBhyQ7dJ0rAuEXmrlDUf7p4/ac0UYbNfQ1vDohzEEgVhXk2VSAIohq9hgXlS2
	 G/paygnkgp7RlRbKE3C8sRdXLtq64YGoeCg0C1SZprDpUgnkT0TbCcFhfLNtxqvMPqvhH
	 1xg4zMC5+zAuWUI8Vrzg9+/XthA49+Y51n3UNWPSwuJRneBmRe1HMNzpxvqvo7fAmiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277267;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LjwerihK6RIa7s/nY0fUIT2MNJuaxXSY9ejt8nrCsPc=;
	b=w8ShaGEvGAg5xUQY5acfz6DohsJZ5JLuWlF9hlhQ496AkzsgMfVjM6UABCvnt2/ePTuO
	 H7Bqj9ee0xadbxtcWTwy1zj3kTOqWfTpn3DIt6kccjbwHJLBGoL9Pmd4SrYxhpQTsCc7f
	 Eb+xAIDSR+iPqqAB+u+QixSkMxfUVqNIqFfw3ozTjnKFT9oF6PS83tGu71/wj7BCsHVdt
	 Wpp92wIQTYsJFXsidA1oTc4NBoN/+5kStYqUJYnBAjpMqWNu8w4HsiFFgW56hax7bwe9q
	 tVX8iqV1Jqr0Kyhz9C2jHe2TMn4i8E6dcG31H8bvTcChlzRUutmZ7JQ+PyEfozHXFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebyRopHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC3C606A31D;
	Mon, 14 Dec 2026 19:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebyRopHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A691F00936;
	Mon, 14 Dec 2026 19:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277267;
	bh=LjwerihK6RIa7s/nY0fUIT2MNJuaxXSY9ejt8nrCsPc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ebyRopHjOVjgyYuj7YByGIZnJg/i3o62nRdV/RZY5fyrk0j/5ZVoGjdUDYkqa1WYA
	 1JnGgZWeaNSez0uYFjfT6VUpUGIE/NvwU0W3ez0f1lQDFFCi1aYa+/mJCTRrM5TzD3
	 tZ99EtE1UIscdWmSdLeij/ktV8Uhm6XQ70oxcLZVlsgcCbpmc8MpT02GKZx7xiTZhW
	 3au5MorTHoCUtWDeTQXStu8cm30AFaBvP5RM8eplw10stcnii34ffRUK1rqP1GWxLC
	 sdc69utYsEEYkPrzN+e3I0FHLYno2+kPDg6P+2HkN+XbbuaepCH190p19eUAkpcrxp
	 hzcVx1zHb/QTg==
Date: Mon, 14 Dec 2026 19:41:05 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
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
Message-ID: <20261214194105.GB39885@google.com>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
 <ax-9I9cPMVvCongk@wunner.de>
 <ax_QxYVfp_QHNDsK@kernel.org>
 <ax_gwCCvOy5kjH6m@kernel.org>
 <ax_hkSfSC88nnMyL@kernel.org>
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
In-Reply-To: <ax_hkSfSC88nnMyL@kernel.org>

On Mon, Dec 14, 2026 at 02:31:13PM +0200, Jarkko Sakkinen wrote:
> > One possibility:
> > 
> > 1. A kernel-command line option for asymmetric pkey operations.
> >    This would be default off.
> > 2. Invert the current kconfig option as default on.
> > 
> > We are not living a perfect world so I just throw this, and see what
> > you think of it (non-opionated take).
> 
> I mean this would great for e.g., kernel bugzilla.
> 
> Being too far-ended with this might cause problems and unnecessary
> stress and pressure.

I recommend proceeding with the current patch.  Backwards compatibility
for 'make olddefconfig' is "nice to have" but never guaranteed, and we
shouldn't let it get in the way of fixing a bad default like this.
Distros will see the new option and decide whether to enable it or not,
like any other new option.  The help text explicitly mentions iwd needs
it, so it should be clear.

Having to start providing a command-line option to enable iwd support
would actually be more disruptive, as then distros supporting iwd would
have to start adding that option to their kernel-command line, as
opposed to simply changing their kconfig which is a thing they are used
to doing.

What I would suggest though is to follow-up with hardening similar to
what AF_ALG has now.  This case is actually easier than AF_ALG, since
the only real user of KEYCTL_PKEY_* is iwd which has CAP_NET_ADMIN in
the initial user namespace.  So the kernel could make KEYCTL_PKEY_*
require CAP_NET_ADMIN in the initial user namespace by default, which
could be controlled by a keyctl_pkey_restrict sysctl.

- Eric
