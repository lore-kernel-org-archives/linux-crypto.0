Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006721;
	b=YaTRWZtCChq42wjebMS4tusbzDDuAMoO9lUzbkaq9nU0v5QIMueGWyzMNh7Jr9RYzi+Z
	 N2jXeB6K1le3WwzAMHNHMypoeXghodyn7rLqzjXJOPmKEwUsDUtFYnl7M0ofY9qj0z9ik
	 5PyJQcaaBVFpleD6PVyXZQCXwHueOxNDRiWbKdJ2p2G5a1VMJpLa0G833onvg3EyVxOk8
	 Y8qvlT40X0M46UgfVN8s/nE5en+aLp2bnpgYj688T97EtywTJNk7+VPqEux4yrUhDu/cE
	 2XlDPtSCJgui6mEWIiusgYsBurvG1/GBTGFBWiQJ0vn4JPg7iZtkY5vBPGc8cryX17Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006721;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LSYm5n8LZcSDnr8V3iI+UT4Xi0GlvYqmOCH0awYboqk=;
	b=e79nnR6VEgfOjzdvjGNEM5CckFCbvLqjXTK2A5E0HE6TOPSdR01stnbXs1qVqZ6W/6uZ
	 lXcUq+DPt7wyfIN9jUkn8nQj2RpkgXLDbJhFrJHb4KZTfoMoz8OKTIZZLL3yhsshqEIQk
	 dq9J2+xAHzpebpl/Muye6cNpgb7bDwDfICIebwSgDXdYPmYWwMqinuR7+K6dMFCCBM2Xp
	 vM6MHPqLeupACnX/WU+de4CGen7dLKqhSn/8agRv23hmY1U5pZKuBcqNFLYaZul2L1gWg
	 Vj/ZzCdXZd5mXhHApELnaedJDnHA+ycjKYx4K40GPw+cFyZ/XEGVKgOk3IRuZkCRCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Dhh69QTj;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5665606A327;
	Mon, 30 Nov 2026 02:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5665606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Dhh69QTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=LSYm5n8LZcSDnr8V3iI+UT4Xi0GlvYqmOCH0awYboqk=; 
	b=Dhh69QTjUnMFpvNRtOljcfYSD2hl8fkmtMiSrpd3e1Yw9XybeAJcFVjbj8XMuTxhEL4iwmD8+Dq
	5D0gz+fNn3sQYFpgCTono74YGYu8fA+06heHO4nzi9u1Pe1DPL/UsFg0YEVOfjK1UCbq4AOOMcx81
	u5Ejd2X3izyS4zh1Qen/ZqkVjRZJfifWir4ZtK2dBFB7u1jPYz3RBWHbX6FOf33U/uUBG6zEXoXl6
	+rzP59YlwdzG3n4kYxU12tzMX42t4Em13KDJior1Ne494xPtigy9E6K+p5yYG8QERtqkbCXH3d80T
	W1jmKzu9biwUi7my/7tV17xg8985kcqWnSrw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xXrOC-00000003Lxz-2Y0U;
	Mon, 30 Nov 2026 10:45:13 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 30 Nov 2026 10:45:12 +0800
Date: Mon, 30 Nov 2026 10:45:12 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org,
	nphamcs@gmail.com, chengming.zhou@linux.dev,
	akpm@linux-foundation.org, linux-mm@kvack.org, davem@davemloft.net,
	linux-crypto@vger.kernel.org, rientjes@google.com,
	willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
Message-ID: <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com>
 <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au>
 <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au>
 <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au>
 <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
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
In-Reply-To: <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>

On Sat, Nov 28, 2026 at 12:41:17PM -0800, Kanchana P. Sridhar wrote:
>
> > Also how about moving these API guards into the top-level compression
> > and decompression functions instead of in the shared path.
> 
> That is a good question. I think it is a matter of balancing between
> code complexity of the top-level compress/decompress API, and
> encapsulating some of that complexity in acomp_do_req_chain(). Would
> it be Ok to address this after the patch-series is merged?

I think we should do it in the patch rather than as a follow-on
because the same problem will affect the driver-side too.

Either the driver will have to do its own check or it will run
into the same issue if someone decides to call it with an illegal
combination like virtual dst + unit_size != 0.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
