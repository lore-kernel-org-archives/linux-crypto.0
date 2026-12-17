Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516644;
	b=18/5ZB7jEtN5pdLM+DxbpUiq0628FfMIesnUwzdmKHwNkHUJngqjulAt0/J19x/sReUC
	 uO+6NIalfpJwABAcN90wx55WQdW2/M3/28VnayYfH2mOn475qiMWYnDGxGxDl0go/6CAm
	 S64Ap/St+K0xt1qfLx8Y4IqHxaGsh7xWKUY3vpA4HhUwXhDeT960mJ/fXB+xvzl3FMqip
	 PfD9pUxcFCIm1CCbH8zB9BareIqFqgOk3SGY1CTUc1ckvUGJ6LRmw6rUNh9ufjsslVg5R
	 mp6+rXDqrwlq0+O6kOKmErG2ke09uEzznBHFDy3GP1Mc+XnWVYEseO+FtvF4pVo9BQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516644;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oheUwSB/CTvRbMShpwKTGjceF/RoJ4ZQmRCFqlVPBr8=;
	b=iUbNOBNrv0ntEZS3GmJFMhFwqQUTXK6acyAa5fwnkdR3v2ZNIOCzuPxtB7ef1QDfS/EU
	 YllCBpqQJEexsIMNYOF7y69Le0WDrxPW4mRFiTEEC3KlJavO95+tHt2vMn2U0tIFrl76G
	 TWzs7PyLgPIYbwoHOCSqleAFwCrAQPveHS+Rm2DltJFtGOAyPBrI/8MfRwCpq66PxZ+zY
	 Wwwsh+LiGuZL1tFY8PoOy040sPYRWUv5GHeMIQBxvUvWZ9ZWhrXiq4MGjkA6IzdU5XLAh
	 yNpup25EMVB3xQGpDBsabOwb+28VBGYqzQTrnUKWzY1RhdbYA2mHtYhDPT+g73Y+sBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=NM2OrEB3;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80952606A31D;
	Thu, 17 Dec 2026 14:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80952606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=NM2OrEB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=oheUwSB/CTvRbMShpwKTGjceF/RoJ4ZQmRCFqlVPBr8=; 
	b=NM2OrEB3PK+E5+8voevG3nzEpUM7iHGIJWQ5I763x2HAF6ErbBvEnQv0QUKmFGDxKULCFtk9+Py
	ObQiNNOZTX7VB/xf7lCGpvTZbNQA98wMP+b+QuAPDNqul9jOAgWFK/93YAMRlWTiygZtaBhn4kHkc
	IXA9GFy0h2kVUATmgrYD1q9BkSLaW5lAyFqhDlzltER48gFtEpY9YWPUAiWfrEMe0mztr/66GuLrw
	TscbOs7Ta4BaA7welj1AkhDe0eDcSVpTkZzvjsIey+uIjRj3yFWj6dzjPUqidFKASRc2il8roWZl+
	RAbIg0nyv58fjnmJ4vdB6cVvaDN0Wtc8/6QQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeCBl-0000000AMPa-1LTH;
	Thu, 17 Dec 2026 22:10:34 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 22:10:33 +0800
Date: Thu, 17 Dec 2026 22:10:33 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Florian Westphal <fw@strlen.de>
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	NeilBrown <neil@brown.name>, mt4022@columbia.edu,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, Thomas Graf <tgraf@suug.ch>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-crypto@vger.kernel.org, tz2294@columbia.edu,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: netfilter: nf_tables: Illegal reinsertion into hashtable without
 RCU grace period
Message-ID: <ayPtWfZQ14hGuCpL@gondor.apana.org.au>
References: <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
 <ayFT6yHcVClppNif@strlen.de>
 <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>
 <ayGAasH-MOW2J7Oq@strlen.de>
 <ayINQS9Q65DTLA0G@gondor.apana.org.au>
 <ayPn-1yuQsbZpXAl@strlen.de>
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
In-Reply-To: <ayPn-1yuQsbZpXAl@strlen.de>

On Thu, Dec 17, 2026 at 02:47:39PM +0100, Florian Westphal wrote:
>
> I will remove this code, the delete and re-insert after swap
> will happen on a DEFINE_HASHTABLE(), not on an rhltable in
> the near future.
> 
> I will take a bit because LLM reviews pointed out older,
> unrelated issues that need to be resolved first.

Perfect.  Please add a cc to me for this patch, so I can repost
my patch when this (and the other user) hits mainline.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
