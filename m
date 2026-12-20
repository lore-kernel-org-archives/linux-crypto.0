Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796064;
	b=Uc+p0As84Yqli+uRmnCbW8a0o2wd8lHIy6Stp1O8T2HuXtzyVaMKuVucAckAFu1n7xqh
	 dnJrtg/buB0ZyVJlQfgICeDtxS0mmcwph9rUCDiunnx9mu+7iKW8ELEk9Y4kG3oVjJYru
	 CRz1WLiWLq0GGwmcZogDBS28KbCUcxsxLcq/VjN1AoAmGVsIM7M3aCWQoOFyltMOYa/TO
	 uGUOcSJD7Q/M5/KHwJiB3HPvTZ63c/k/YQVYI11472L/agU+hCRJj2kPnREp7tSs4VEy8
	 9/IUMe21l+elKvs1AZFfcQeRiQqcw2cizqac8S8TUUB7pEu7bCQDlt7jNbk3WSykoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8JeYj/3/mzEgjD/s9ou2V9UQy/zkxYZdSpSdUA9nREk=;
	b=ochXAUkRP3M1X5ldUvs/4J5U4QwF4efQQvA4CgCeWZZkVu5WRluU3uvTDus7l3/SnaPC
	 WzNpMDU9R0B5B3vXudfXMXz1e4xO5zmV5d1h5ZQHp80r9UIaZyx0QuIElyMQsQCB6g1MU
	 BjoBPftrY/62j15Tl5ohUrb4ezmk4p9q3bBRX5WwiilVqyiIQK2M660T8yld1cn7ftglR
	 /dY89BHgaBslX9oW7u2gu+qpsUW57Pjb/I8PA+Cym/urpubBF4cr+9WNiqPwMKSlOrpUF
	 jh1g1fMqg72E2fZy48F39xsjN1ClGJ2Gr9323OJEiCtVGgVIq7gcMkfRjm4qebOKAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g/w/liPw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BB3606A31A;
	Sun, 20 Dec 2026 19:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/w/liPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A1C1F000DA;
	Sun, 20 Dec 2026 19:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796064;
	bh=8JeYj/3/mzEgjD/s9ou2V9UQy/zkxYZdSpSdUA9nREk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g/w/liPwqO5y1Tu/KHd5h+3SahxfVFzl06OoKlmkuSE8VlvcNLbXMciyRlyy+zdl6
	 KfNHdjBvEoeoTIjueRimwy/ih7H9iDnRdBEKV/lFdybc2G5I5EPrkDQ6VSOrIj05Il
	 wGPBkDcuAkudlIfnHddUjjvLGQT3vl7r/GWbsuCk5iH2GVRdn/h6SbXJ0OvV4d6CdY
	 cGmRVjgtH7y7yM/iyNPmJsLENJEM8wC4FpRE7RDaMcyAZRGlIAYFXlUI8Y1e7RRB92
	 oLM8x11P7MwBf4e+sTzDnlqb384CKfmCBqHHt8AoDaLIUSecZL1CjkfjImkGm1WrKz
	 nwpBMf9PCaoWA==
Date: Sun, 20 Dec 2026 11:47:42 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in the
 request
Message-ID: <20261220194742.GA6798@quark>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-7-tomaspaukrt@email.cz>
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
In-Reply-To: <20261220190011.313877-7-tomaspaukrt@email.cz>

On Sun, Dec 20, 2026 at 08:00:04PM +0100, Tomas Paukrt wrote:
> The state of a hash is kept in the hardware and in the context of the
> transform, and partial blocks are collected in a bounce buffer that is
> shared by all requests. The hashes of concurrent requests are therefore
> mixed up, which gives wrong digests as soon as two requests are hashed
> at the same time. Moreover, update() takes a mutex even in atomic
> context

This sounds quite critical!  How were these bugs not noticed before, and
why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this
driver already marked BROKEN?

- Eric
