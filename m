Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623366;
	b=LR3NmVpET16oSy5qs5tI6S0aLx10Tw0xQ8ZCi+B/MWz7J5Gy0c6NK02BYDYp0wtny5WF
	 o6u8iGqnO5HYaYZBec5W07o2IzZHNj4hIEfly2/uIWCmc5AaU0fmf1JO2VpEp1qE9D/6o
	 t5MuloQRuQs/zKqp05tf60sk6uITMCVBLUvLgmWqSRBSPD8dkAiBcSzJJ7ioavwRhlooK
	 QtW70hf7Q6w3EdQaMF+CZ4s2W3j4DRQLtgGWWJ1p8uFuteQOWasStpspG1c9JKgebMExw
	 Y99PRJAzCy7T2lcASr9dpJcQIcFCC0ZK47BWzItr/8V3QqrqYt053INfsasS4lZRP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623366;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DdXZx3lEYlEZo1kc56JOxvdSk2lpzjjridJTUoargEM=;
	b=VKV6WByOS7nDpyyfqNXihf1BWXwRF/9odXDBLW2t738OLY4TOmFv2v1PzPxp818KDbrh
	 02Ksu0brwZkI7hf5ryJlsFliR7anwbSD/XTXXMPkDR3mQQ1dBL2uE9dCOr6nZyrIWpAD1
	 PpFn0IgiEEiYhLSZY0B2lT86WJvzi+U6FUI5pRcuuFrUtaRJ1x8mZ5vWv7FhPwHxpKP47
	 ulgksISJVq7wL0YQHwMIr0J686WB8MJHlv83d+Qs9C2HEZoMUYqc4q/dXr3MQNl0YuuRZ
	 Q1bNGU/bwPVOJnEQaot+dWFo+zcLsEGUfRyOhDRI+/LK4vg49rYl/pgfZU4urJkiaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQZF1zXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74234606A32D;
	Fri, 18 Dec 2026 19:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQZF1zXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C171F000D9;
	Fri, 18 Dec 2026 19:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623366;
	bh=DdXZx3lEYlEZo1kc56JOxvdSk2lpzjjridJTUoargEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YQZF1zXwrsyOHlofKUQhn95JNSZUWKumwNAA7xEfIcOXGlolmUw8bSfPz4goJafCF
	 VGIBw1GWnNqzgyhF4YbPaVwEA/SZcPi5jX8D3a1voyljt1c0o5BzArX8EzUKFbB2Fm
	 pMLE04+ZDkAHcXOuPsXEqWrDz+vvMiXbgeV0egE7fcFAUyh+6NVVgfvp8BKZrFLD4+
	 xeGicuVTcBGEOgOMItEsGbLnP1fWif2WCdd9VZpq7vyPB9eswx64wpFVF3bYEfxaDv
	 dXpFaW1+WfyCwqYU2FJIXS9OA6sfJ8U2nBZeH0hHMykEc8sp63NMZLfYL+lkcVcpQg
	 QMKvAvmViU32A==
Date: Fri, 18 Dec 2026 19:49:24 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: hang.suan.wang@altera.com
Cc: Dinh Nguyen <dinguyen@kernel.org>, linux-kernel@vger.kernel.org,
	Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	linux-crypto@vger.kernel.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com, chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
Subject: Re: [PATCH v5 0/2] Add FCS Random Number Generator (RNG) driver
Message-ID: <20261218194924.GA3296188@google.com>
References: <20261218191550.4181604-1-hang.suan.wang@altera.com>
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
In-Reply-To: <20261218191550.4181604-1-hang.suan.wang@altera.com>

On Fri, Dec 18, 2026 at 11:15:48AM -0800, hang.suan.wang@altera.com wrote:
> The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
> block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
> generation flow and is seeded with the TRNG hardware block.

So it's a PRNG built on top of a TRNG.  How much entropy from the TRNG
is the PRNG seeded with, what is the PRNG's security strength, and how
often is the DRBG reseeded and with how much entropy?

The hwrng interface was designed for TRNGs that can generate an
unlimited amount of entropy, not for PRNGs that generate output
deterministically from a fixed seed.

Now, in practice Linux only cares about reaching the 256 bit threshold
to seed its own ChaCha20 PRNGs.  So I think the hwrng interface design
is a bit outdated: implementations don't *really* need to be TRNGs.

However, if an hwrng implementation provides less than 256 bits of
entropy, which the kernel then multi-counts, that's questionable.
Really we'd need a way to express that fewer than 256 bits are provided.

Could you clarify what the numbers are on this one, and whether it runs
into this issue?

Also, SP 800-90A includes a lot of different algorithms.  (It's also the
same document that included Dual_EC_DRBG in earlier versions!)  Could
you clarify which algorithm is actually implemented?

- Eric
