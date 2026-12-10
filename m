Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890892;
	b=fassfBq3bEzona1DvWO3s6EdvrbQ141O82Z7+YNXNcJ8FYaK3xYcgG2f+yJ6x9U0Swkn
	 WZ4YUOY102RDnSLmAxtUb2vfsihAcBdnA0I05UGaT1GR7TYXRRJY62KGJM+SQCNZlkcgM
	 jVgq3ee0F7vh3AVcbraMcyRivBphnFL1IoIysDvU6PiuyOK4mtB5g+DIM8FEwMlpU13V0
	 JHkRHo+XC84U6mumsf2ikMtxwM9qVgivlnYQfDH631DeMWqZ42LQSEMmzjXxUdK0hKnyr
	 aMQB/+4L/9ac2Cvx3gs1Hh/lcrW8CXGWlWdJi7ous2slvDUxeilWoqwQdqJ8OfS2QdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yNWjVd8kCkKrDNi4CUD2FpMZ7z9psKqbtJ4oBvizT2g=;
	b=wlRQaWeldZd//xgeNJKLcj7FWdp0F5mDghoV8MwzP4dIzjXQTpOdZXcfsW5zWX+wN+8Z
	 +9VRSNdkzvb5nEg0stQ9/hx5g3c9/uUhfN4TLVkD+MFIVmRgmrtIcAoDT9TTqmQ2YZY/A
	 jd9OGM5S2lWpzudJnGkLqcHsl9qz7SpGCc4PH4OnSNaIkPCndqxD9tzXASICqpc3M8mQr
	 luP2bl2VDc/oghtusSs2klxEL65t1paIIomwJQv+io/hrqFK/kI0SseTJmsOgq9W6VyU4
	 Z/7JHVCYCysnktj9sTkR8ckfJ+LXswlseO1xu53ES5vImupiztl7dSUWz1zfVQGYbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYn9zyDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80CF606A31A;
	Thu, 10 Dec 2026 08:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYn9zyDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6EC01F0092B;
	Thu, 10 Dec 2026 08:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890892;
	bh=yNWjVd8kCkKrDNi4CUD2FpMZ7z9psKqbtJ4oBvizT2g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NYn9zyDMhf3UzF6/05oId2+p+fKZr0qHvgwoEyLQZ4poFbsKBVm2UAeZYjjvVsBf2
	 BmvntARriQfQtGoABi/RyUjDD3/h5jfgozmwcs0ezMUCH18KAmIkH63MueB00TVq0t
	 4l3nRva37lWWqdBK0N1vZPRKzXXRDbUlnee8zqoCalEcOjtxbCSf94QxMWovKLzlHh
	 TgE4poEjjjpg9hqP5L03vpUBvwufKkKPyrRTaV+j8EFBhUS009LxAPJWZijrGJThlD
	 Q5Zbyfsgm89c19341KWqqUhAyNLf9AM4YKsF64sn3git+KmIqzVlyajFBjM7Xm1sT2
	 qML3GGALXtVrQ==
Date: Thu, 10 Dec 2026 00:21:30 -0800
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
Subject: Re: [PATCH v3 0/2] Add FCS Random Number Generator (RNG) driver
Message-ID: <20261210082130.GA11936@sol>
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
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
In-Reply-To: <20261210044711.21178-1-hang.suan.wang@altera.com>

On Wed, Dec 09, 2026 at 08:47:09PM -0800, hang.suan.wang@altera.com wrote:
> Unlike existing hw_random drivers, this RNG produces data only while an
> SDM crypto session is open (for example, via FCS_IOC_OPEN_SESSION on
> /dev/socfpga-fcs). The session belongs to the file that opened it, not
> to this driver.

That will need to be fixed before this can be added to hwrng.

- Eric
