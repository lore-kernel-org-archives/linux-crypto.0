Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108233;
	b=kKacx8g7tHtlkZjAbHw6gz5Js2rSdTl2JyqRfwUthdZY1RR9wYsHRq2qBgifYvz/MS34
	 6L5zRtNRgqDwtiVvWWImQk+K7N6OnDJBdwJjc5UXLcP08ePI+brRyCrMAp6Pf7j/3ciPN
	 NMmqYQRDZXrJydc418snq8WuR6+uWzI+PP4pg1jnnQE/9TM+g+IDaykRC2PHEUKQeNkYm
	 q5rP6R3KEl4oMNGdfecUb7e+DpMAezvMYtkjLr4A+LZKMrNFpIFvD21ejZpHUUT+tCiOn
	 wrjm5E0j04n9DJ5q++twpGP4fREvJP9h+lebOzOwVScIASCJlIwXQJ3sW4SMSf15Cuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108233;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=imiTvhuoVtWKn7D98gByH6KaKJLKK3Vo/Dl7x26y9Kw=;
	b=2saHxCebhAGqJkwPcC0kF5RuueEoFwDc2sr2fPAfWUhAznLEz5fjD7mk8T0nKLa+MJHP
	 tq/vRJQPl/GlCH/t3BTuuk8chsB9uLAi87yNVDFNZYxohCrl1VmhFqGmY+7mKMO2YbrOJ
	 engd1u+S14e0OkvQqo0zMCjZwV9r0pR8I1biOhTZRShm7Y6IENKUhyfnCeeG27M6BwlN4
	 50qwsJxaeVcdDdfZPn0cSnNvzXB2MRnBrGfgbL+FrhQXHdOXL/0slIL8Bo7HcHI/Il586
	 AhF0Js4798EptCG0FnfBkwWrq0YpWGGkkibwD9D1Wh8tQWPQEw3FjKMRAnfhODdTywQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaB7icLL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2216606A31A;
	Tue,  1 Dec 2026 06:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaB7icLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038681F00893;
	Tue,  1 Dec 2026 06:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108233;
	bh=imiTvhuoVtWKn7D98gByH6KaKJLKK3Vo/Dl7x26y9Kw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AaB7icLLILjpffAFV9f20woO7Gonpzn/ut4lv1DRfeZnqHKqenFtmFVSCSDyu2pwu
	 mPFgJlV6GFBdE2ABKsIlNRb9E+SvmDStnI1Eqd2wk4HN2J+rhyY0jzGW/dMcgskhi9
	 /wbx9BtvvR8y1RMTt7GHydRkEIrHTb+H9toh7rVNWm9aJjG/I1kHJRS2nAfv0l++R8
	 iBmc5rOiuUIL9ASmpV+QowZtnhuj1uNgW1km1LwrKWaA5kJfafvpdnvVfP0/aZBwqc
	 lClCRrrAVhH+ri5niN73TQGY6nfgIBkiyHSdhAVw9jfj44gH2IR4T7trcQgKbBYKZm
	 uEvy9y1r+Xpsw==
Date: Mon, 30 Nov 2026 22:57:11 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Hong In-su <his1415@pribit.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, sd@queasysnail.net,
	andrew+netdev@lunn.ch, csh0052@gmail.com, oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
Message-ID: <20261201065711.GC7060@sol>
References: <20261130062722.7504-1-his1415@pribit.com>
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
In-Reply-To: <20261130062722.7504-1-his1415@pribit.com>

On Mon, Nov 30, 2026 at 06:27:18AM +0000, Hong In-su wrote:
> This series adds ARIA CBC, CTR and GCM support to XFRM, allowing
> the existing crypto API implementations to be used for IPsec ESP.

Does this provide any technical benefit?  AES-CBC, AES-CTR, AES-GCM are
already available and are much better supported.

- Eric
