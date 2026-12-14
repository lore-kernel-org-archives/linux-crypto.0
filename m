Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251477;
	b=ecbTCRUiLB3AAKJegGx6RCGA/6rSpV89kn9V+JvNvr/VTMR1yYslLsl9jFsNeeJLfzN1
	 n5i1aXHKpZFBGj2ald2hDNSmex/y2moE/ylifTguyZQOwwSwt3pgApWzoLtMS2Cld0m5V
	 y2vGJAhMYiY6TGPzeUdN3b9nw3KKs7mycKuh7nv80VnIw0GaW57wBz1eJJezMIvhsQ/HY
	 Orq7z9eUC5fb5n4BptEgP9BdlFXdSqp3pkE7RCReLTiHBZ7oCYYI29kjp9KcC7jeoIXng
	 aQOhUkJkkyKFf3Eev88IMxeUITAse1aQI2BXlW+/lzAo/b7Hcs+Wh4pz/mvgyJrvmzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Px/ZE38ycPLdTCe8xAe8VjkK9ezppuVT/eWKtv7HrcQ=;
	b=PECfPEa5lpmzqYx9iw7K8ToW7g5WnDMFR2EZu74wH2q/UxEkOwijqjsSZJPY6cX41Hyk
	 g1g5x7tojegJFPcgt4+sE5lVkRfME7FxPeYhdUhEXzQbtgaTFDjoGtP9lU3Xq+X3yr2kk
	 IhZ/KrTb7kvxBR45Jvi2C6fW06OhIK+iYFNNS2UcFHrXmcJIGzGDwUIjoeM3Jas5j82zI
	 XKb/vJE+Ekgt/4kjyDhhRnC4G86a/aqvMSAQ/l0CytdE4l9WX6x2yM17d5pPKl1uFlhDI
	 3ddvDqcL6cfNYnt+kGv/zxx++mpNwIAjV/+ijGB3m8qjHehFDvLVAfzdhY3O0UqIzkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqFFrHc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 62ED6606A31D;
	Mon, 14 Dec 2026 12:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqFFrHc9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B04D81F01563;
	Mon, 14 Dec 2026 12:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251477;
	bh=Px/ZE38ycPLdTCe8xAe8VjkK9ezppuVT/eWKtv7HrcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HqFFrHc9mnT2/c8/5WCm0jE1yHJKiCiEviJTsw6FRPqM3vqdAPIT/S6UrQJlxg7KT
	 W5087kd3JDxOYxUtue58uIBJdEH61zGP6gZ43ii0OSDac2JeHsSUzRH0L3FqsdfmMS
	 hIr8R14nEx6/s93EjSmxku5eyQoKki9JZ+7IFTdRKHZkv3rW6QI5ZHl4hQrlwAwFt+
	 kB3pWsB+ycEHgzx0ExGgh2GT4enrCykbpKGVv/iaj4UP8WjiePCYhdWNqHAhVuo6MP
	 mLVdevLoD9TTMrZBJ30eeRasqpImLWnPHh9uPhPn8JDKvY7KNzy1taEj9suG+bS47r
	 qLtrIAISXptkw==
Date: Mon, 14 Dec 2026 14:31:13 +0200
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
Message-ID: <ax_hkSfSC88nnMyL@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
 <ax-9I9cPMVvCongk@wunner.de>
 <ax_QxYVfp_QHNDsK@kernel.org>
 <ax_gwCCvOy5kjH6m@kernel.org>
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
In-Reply-To: <ax_gwCCvOy5kjH6m@kernel.org>

On Mon, Dec 14, 2026 at 02:27:48PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 14, 2026 at 01:19:37PM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 14, 2026 at 10:55:47AM +0100, Lukas Wunner wrote:
> > > On Sun, Dec 13, 2026 at 07:25:00PM -0800, Eric Biggers wrote:
> > > > TURRIS_SIGNING_KEY is a separate key type that doesn't use
> > > > ASYMMETRIC_KEY_TYPE or ASYMMETRIC_PUBLIC_KEY_SUBTYPE.  So, KEYCTL_PKEY
> > > > can't depend on or select ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> > > > 
> > > > Also, enabling TURRIS_SIGNING_KEY shouldn't silently enable asymmetric
> > > > keyctl() operations or CRYPTO_AKCIPHER.
> > > > 
> > > > Having a hidden KEYCTL_PKEY symbol selected by each provider, as this
> > > > patch does, is the right design here.
> > > 
> > > Understood, thanks for the explanation.
> > > 
> > > Aside from splitting out the cleanups, this is
> > > Reviewed-by: Lukas Wunner <lukas@wunner.de>
> > > 
> > > The patch may cause breakage for iwd users who don't know that they need
> > > to enable an extra Kconfig item now.  I'm not sure if that's okay.
> > 
> > Thank you, I'll let this rest for a while and think about how to
> > do this properly.
> 
> One possibility:
> 
> 1. A kernel-command line option for asymmetric pkey operations.
>    This would be default off.
> 2. Invert the current kconfig option as default on.
> 
> We are not living a perfect world so I just throw this, and see what
> you think of it (non-opionated take).

I mean this would great for e.g., kernel bugzilla.

Being too far-ended with this might cause problems and unnecessary
stress and pressure.

Br, Jarkko
