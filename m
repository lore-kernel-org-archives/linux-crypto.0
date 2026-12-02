Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236958;
	b=C8NXh2jMWtBM3O1W1rzG6Pfz5jhVwHfyQrx0s/ItYS/mXiCGd5UPJGpDuhRnER28kdLU
	 lobKh/G5EUDoL2N9Z31yvWYiK94s2G8WVtVOilxm2yfkct0/8sJAEOnh1gGg7mgw3/BoB
	 cDuR8wKzJ7QZ4qZAqUWcqB3UDk3wSqAx0XYVoDob+IHVmPEowmgyyilH75W4cy7UCclAg
	 QERB+ke41873ASQ6Zusil9oRseW3Gy9eGcMVZROphpQzeIJe78wOUA1HNOyanmKziqBcO
	 3CeRFRsrdPn7S6B9kb9xMpCqiOFr29bQ26rCLuJWj5aDXNyzrqDUTieWuqHAspV/q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236958;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RrZK+yS7ys6YwARnuYmMl4oQ2+EyAPf4dIxK4yGcQlg=;
	b=MspiRXQ1weQnMgQuvtmVGxoxM1msSy1Sr0ZtreeqbJmTC0q7DPtJSI2RB6DZjJhxylGs
	 89rmUmf9yWBqNUAQstPKLsa1cSMlTAUwSCRpSYglcXAmGLuYhzOBLfTnHIvx5LWXxBrrv
	 /i8Q9LMX2Axit8cHVbIrcABto73qpP/LljcXyR4QHQ4JFpd2ZPfRM/eCkWuNLXkJRM4iy
	 zvTN3K3ce7u6LLGKKIDjYWK+AUyE8XtJGW/WTAjsBzSYi96VQJl0ra9HP4sg7+uIHDPQS
	 VUFw+/Ehl99SExn9fbYkT4YxhQ+hZ6klzkAo1kxSBJBGEhq1/KnoWssdL9aFZtfB/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqbDzqmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1AB606A684
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 18:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqbDzqmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9991F0089B;
	Wed,  2 Dec 2026 18:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236958;
	bh=RrZK+yS7ys6YwARnuYmMl4oQ2+EyAPf4dIxK4yGcQlg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AqbDzqmp9S1Ee4ANLHh141Kke/FHOX0jwthXavI+zBNc+jgxomYH4ppjYMFyp0KAX
	 LfQVipfJ+E0bAExtqt54WxNfGvUh5J+O+eTSYfE4kD+/zDll1pn01Jur20hfFrI7gF
	 8MQj2Fhu7c/Irn3Jy20u8n+wN1Fs8N33pVKz0+BDxQAIR2kMoWK7CjSGKCMuWXcDNu
	 8IQDWukP9qZs2HJGrbXAy1YR8aU8/1+E0yJ/Ud+PFFfg3oZ3VybGRx+0zzqBFoUlVm
	 iA4UzVGjvL0usIrbcE+3btI1VhfB1TVtNXHzgqddQd4uWi3IJ5l5+/odFuzxcileus
	 WyBO0wN4Ai3dQ==
Date: Wed, 2 Dec 2026 18:42:35 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: linux-crypto@vger.kernel.org
Subject: Re: crypto: consolidation follow-up to the adiantum ChaCha library
 series
Message-ID: <20261202184235.GB338490@google.com>
References: <20261202175351.64499-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261202175351.64499-1-laveeshb@laveeshbansal.com>

On Wed, Dec 02, 2026 at 09:53:51AM -0800, Laveesh Bansal wrote:
> Hi Eric
> 
> Thanks for reviewing the adiantum-chacha series.
> 
> Next, I plan to work on the code consolidation that came up
> during the patches.
> 
> In note 2 of the v4 patch 2 I wrote:
> > We should consolidate these into chacha library as a follow up.
> 
> https://lore.kernel.org/all/20261202065022.46893-3-laveeshb@laveeshbansal.com/
> 
> Also, on Fri, Nov 27, 2026 at 04:10:32PM -0800, Eric Biggers wrote:
> > I'd like to provide Adiantum support in lib/crypto/, but this
> > might be another worthwhile intermediate step.
> 
> https://lore.kernel.org/all/20261128001032.GA179262@quark/
> 
> I wanted to check with you before I start, so I don't duplicate effort.
> 

I'm not planning to work on either anytime soon, since there are other
things I need to do first.  So if you want to try doing it, that would
be great.  Thanks!

- Eric
