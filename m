Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266876;
	b=xO5pqXle8hk746cHR9IHPQmhn2HfGSCNzhD/Bt2m1M3pF+Tbds1NRZ7GRbUCoea6/MAT
	 ZIw+pJ5QUqQLyv+BIJwqffTtkp+9ITE59iWTWD1TKie7ceJFltUzDBnv1/Ae0u6vyPkHQ
	 ibGGA4TVPvt018oDOuDafV+rnEjDxUwcDcsbw5CwdbfJRzImgYrXR+kvuz6p2MGk6rZMZ
	 eHMSYljvegbw0eU8B8AFXpKhRmG3HJ189Apc6tCWkKUhigYfvGYEQ02Q5JuATT+XtTxI9
	 RDOK6pchALSqisXYmp4S8gGRJlAWd4lVm+Jr304qrlUCHmNf1X+OX8wVQFAl/gCqWdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xJjAOdHL2EsMv5VMy3FrvPojYHlod/cY0RuCuODe8tM=;
	b=dD5mRqX5VqKYFvd0NAOHua6gNQ9xa48ZXYfA87RSFzBrG+fHDE0wYWZZeZ4jP+HL9Eh8
	 JioaMqrELPu2PCDfc6EgtXraEQH/Dh2HSEm+SSzDukbl+J8kzY1H48Qswr9ae8PgM9La0
	 LsAK7e5HHCadzhSu9+YU/+Qyqp7IPXMlG8aKVeBadJoPePJ3KHVYlGz5vXM77HO2EbsqQ
	 EfyIu5DdX9OVu2DQDT5OhPthmkB+uiolD3ycjRLlLAbY/7adpwz8lJLav0Qua6JUay94F
	 d1df48jzQkWOuZxD41jfw1kaCb4wwV5fhGDxPo76GpOsJz8IWu7JKi2o/WQAkl13VtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzfdGEyt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD6D606A322;
	Thu,  3 Dec 2026 03:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzfdGEyt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D1C1F00893;
	Thu,  3 Dec 2026 03:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796266876;
	bh=xJjAOdHL2EsMv5VMy3FrvPojYHlod/cY0RuCuODe8tM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LzfdGEyt8c7EcfrZroRIkobqW5j02OV/fFxYjuGcqrmIkiXSmkby780pVgdxUi9AZ
	 Df+icDXKP9S2yN7F24xR+T8qND7orz7+QkjA5/EntHp6NJgc9aRtEaCBWVsSmx6fkp
	 u1eO3rjHjFXfJu8Pr4SOxRj8Y2NysS55ZarllM10g3BwsAjczoln5CZnoA1l0/q+c7
	 3tagsBM9cc4LggUQ9q6p7Y4zQMJaMUQjWDrGlsE2Ks0crSCw18on8unHqvM3fEb24r
	 d7lGcomEHUyKBFasVopA7/KP3J0np4GESLyDwcc6gCIitHWBaF8egcpb4OfjKDO+E+
	 sTsyHgb2o018w==
Date: Thu, 3 Dec 2026 03:01:14 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Hong In-su <his1415@pribit.com>
Cc: steffen.klassert@secunet.com, antony@phenome.org,
	herbert@gondor.apana.org.au, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org, sd@queasysnail.net, andrew+netdev@lunn.ch,
	csh0052@gmail.com, oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
Message-ID: <20261203030114.GF338490@google.com>
References: <aw_YINcm2NPEPSl4@gauss4>
 <20261203023448.64310-1-his1415@pribit.com>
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
In-Reply-To: <20261203023448.64310-1-his1415@pribit.com>

On Thu, Dec 03, 2026 at 02:34:48AM +0000, Hong In-su wrote:
> This is not to suggest that AES is currently insecure or that
> ARIA is inherently more secure than AES. Rather, I believe
> that relying exclusively on a single block cipher may limit
> our ability to respond to future cryptographic developments.
> 
> Preserving cryptographic agility and maintaining viable
> alternatives, rather than converging on a single block cipher,
> is consistent with the design goals of IPsec.

IPsec already supports ChaCha20Poly1305 too, and a lot of effort has
been put into optimizing that for the various Linux architectures
already.  So it's already quite well covered on that front, and the
national pride ciphers don't really bring anything new to the table.

> Furthermore, ARIA is not a new cipher implementation being
> introduced into the kernel. It is already supported by the
> Linux crypto API and has been supported by kTLS since commit
> 62e56ef57c04 ("net: tls: Add ARIA-GCM algorithm").

Yes, that's legacy code that should not have been accepted.

- Eric
