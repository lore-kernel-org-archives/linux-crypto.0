Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054682;
	b=kt0Gv7soNWmFPWB+87YJXHIvUvBC8mWBMx0PbNwC5i/bCzj70GdelsZJ5T6bxT2J3ZTo
	 ih1MhNzGnyOGPedg7q1D/0aMx87beroenDBNwGuX27YWaCo+Qz0aT5j8ma5cWjCYgJ4bj
	 m7E4bgWgbNnM3Ze6nW4R9r5UlFX0arhq7laf8pR2rvIYOwJpMPvz/gUvdNJCXxwa69Yri
	 tYCtaSQ8owbBiyivHLEznz9X3p1qLShrEr9+KVgkGxOG2YfC2JQ4qmiJj4X48g0TxdegG
	 TpbC4zyytv7fJJ7ILIv2pJ0TgOAYgFFnWrvjTNKfvXj5hx5b98TOOkVetCTiS0S4BCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GnXwjKXKQsrme9PNSPsKbyq3UuY7EWGwqzvOfh74wE4=;
	b=Mcuhz9hLbCMzsN1RIVPIvND3rql2a5CzNzKEpmtfeEBNwmpM2Yltd/nDQy6XrmLh87bQ
	 XIj9J6soZLKK82XixfiuSILpjtrTdrojNa1BjcproaBsKj/aoobWUdDzcH9aWFdKcfNgj
	 sXY3HhhV2yB2TTmM8F85gkCEsoxT5GWKClsYPPT1VnH04lyNTBOgZmz6xa9ZX9qQtBVTd
	 CcrKTXw5lQZzraCgbGOVZBS0fT3ua27FD4L0JNLC17e38SlCpU36GLfMYz5hxd7KlUSU+
	 v6dY47QHThmWCrKDnkt2YpB52ltsPQ1rbmIj5KBmxIGUebjUw2YSuisRjwtOt0mq94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Uj/afoCO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A390606A31A;
	Sat, 12 Dec 2026 05:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj/afoCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532BA1F00936;
	Sat, 12 Dec 2026 05:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797054681;
	bh=GnXwjKXKQsrme9PNSPsKbyq3UuY7EWGwqzvOfh74wE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uj/afoCOeD+tOAD8jO77pZoxwjmM09dBf9bu1IMqpIUeIPag8yglknUFEdU4MvtF7
	 6Nh21JMHpy6/jjneyl5a2iQSx/qXlqX1F9CpdS/YMU0JUm+uCAhzzqNXDd8mX6wfB2
	 QvsywNczTzrC5e3WeCFOvYLop8VcSkgcZjq6cc1ux7vGS+X6O4FxpHkRcviMiucQCD
	 CD1RSpB3Hod3sv3kaIt/JOygjAb9wzeJllAfpyfYXVKldyr2j6La6cFB0bQCwJPmRc
	 liHLAzO9iBL9xSpUOLPAh/beQXnGNIeS6Ec+ivRbW5xhfZUZq0l+06pB4iXrg3IC9C
	 gJ1XMX/goWbtg==
Date: Fri, 11 Dec 2026 21:51:19 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH] KEYS: keyctl: Decouple public key operations
Message-ID: <20261212055119.GB15794@sol>
References: <20261211181216.963169-1-jarkko@kernel.org>
 <sashiko-outbox-264291@kernel.org>
 <axxCjM3OHv_65w5N@kernel.org>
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
In-Reply-To: <axxCjM3OHv_65w5N@kernel.org>

On Fri, Dec 11, 2026 at 08:35:56PM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 11, 2026 at 06:28:29PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] crypto: CONFIG_ASYMMETRIC_KEY_PKEY defaults to n, breaking
> >   existing configs
> > - [Medium] crypto: CONFIG_PKCS8_PRIVATE_KEY_PARSER lacks
> >   CONFIG_ASYMMETRIC_KEY_PKEY dep
> > - [Low] KEYS: commit message refers to CONFIG_KEYCTL_KEY instead of
> >   CONFIG_KEYCTL_PKEY
> 
> Let's call these A, B and C.
> 
> I'd presume that this what we want:
> 
> 1. Do not follow A.
> 2. Fix B.
> 3. Fix C (made a typo).
> 
> Please, just say, if I got anything wrong.
> 
> Br, Jarkko

That sounds good.  KEYCTL_PKEY should not be on by default.

- Eric
