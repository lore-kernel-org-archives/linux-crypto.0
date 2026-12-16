Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393739;
	b=FixlEIpqRTE46/9ujlVX4rIDV8aOMPHdm1LHmcfP+mv1vamAG4DC0N7yPXkzl81wEQcW
	 m+2UaS5NLBgg08aM4vPvxywHUnu2QMTzXkYzwAVBIF8v7r1lX6Ze+6qXje58jbB/XY8rW
	 bG0shmZSiYM8MEdopROfW9hIJFyFO1QOGecIJz2ygb+OyjwKUyQeGe9WVfWZfjr85UXZz
	 CVvZSqCNQm04IKlv81gp/MLBlmo4hRVeCWOEM17mxkebT3j0JWDxlUgFWrLrSBrlI5jYk
	 0p/+GlnfwURogMMFzWu5ktG0PhaPNqrnv/LKaurw3u6Ivj8rYj/BDreA8RLWTZTmcWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CfLzGl/qGGGG5wK5X3kkFKIJdd1Am3PAl6iryBDUEV4=;
	b=Hl/BdAle8na0YX6n791+/UBd6AqLG/rGHEk2++dygdzYNXlw6chtHoGFMU/crYAT4imr
	 WGRYxBT/1cRoXPPoVXyITVTO67+LUU0aLqLJpoTjOS55KNUqxKBvKiZrigJDNeZVP9C8G
	 dxUgXb5ykYSCmZjYp6dKwrbQWdnZOAw+1xpp2lKErBeL7soVZ0mKsEJRtkjQaLg7jlB+y
	 3pAL5s/xYjirrRD/FO1dORNIUuU9Lzi60eGP9G5dz2eZoMiVW/ajplVOGTV3FYyicU1Us
	 7VNLNoDRcglf5Ddov4EzFfvt8CasZhcWgU6ht59JhtN8LAiNeRR4ECfpzQuV0qwE24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PNx8zlOI;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B713606A31F;
	Wed, 16 Dec 2026 04:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=PNx8zlOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=CfLzGl/qGGGG5wK5X3kkFKIJdd1Am3PAl6iryBDUEV4=; 
	b=PNx8zlOIJjsCZX9ZE/PwRNzTFo7l4hpt4+PtWWBl9bWIP5u3XWaGjZyDDCNM3pSuixPtgfgNbaq
	KhTmvpqsjGc50wr24MkZG1wGCUfP/Hf46dq9E71RDamXF3otxAJOteWf+zaa5VvKl85mfvSVEAZs5
	hKNs+1AzFPcr5SWWQnm2nOdMgUCMfchminJ+vkPWD/i5wdiqjZEacuKURlOLe7zoiwHo1BUrFSs4t
	khUvHUDTJiPIrmgfVAbbJUlSFU83YGYODmn7dxaXMc2ae60ulWJfhrFYnAzfB0DV2S8IArCbgxI28
	batMTpqYQPBMYMcUr+lrXW805y2+VwoSa/ww==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdgDR-00000009jN4-041v;
	Wed, 16 Dec 2026 12:02:10 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 16 Dec 2026 12:02:09 +0800
Date: Wed, 16 Dec 2026 12:02:09 +0800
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
Message-ID: <ayINQS9Q65DTLA0G@gondor.apana.org.au>
References: <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
 <ayFT6yHcVClppNif@strlen.de>
 <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>
 <ayGAasH-MOW2J7Oq@strlen.de>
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
In-Reply-To: <ayGAasH-MOW2J7Oq@strlen.de>

On Tue, Dec 15, 2026 at 07:01:14PM +0100, Florian Westphal wrote:
>
> I see, so it narrows the problem down (can't find C_rename while it
> hasn't been re-added yet, while as-is we could also miss a lookup for
> 'foo' when 'bar' is relinked to the 'baz' location.

So in general rhashtable has never supported SLAB_TYPESAFE_BY_RCU.
IOW we have always required the users of rhashtable to ensure that
there is at least one RCU grace period between removing an entry
from an rhashtable and re-inserting that same pointer address (it
could be a totally different entry) into the *same* rhashtable.

We did have some support for re-inserting the same pointer into
a *different* rhashtable but that apparently was never used.

Also, even if SLAB_TYPESAFE_BY_RCU worked for rhashtable, for
rhltable it simply does not work due to the embedded inner list.

Since this rhashtable feature was unused, I was trying to remove
all the complexity for it (nulls lists), which led Sashiko to
find these two existing users that were using rhltable in this way.

To re-iterate, you must not remove an entry from rhltable and
then reinsert the same pointer address into the same rhltable
without waiting for an RCU grace period.  The inner list used
by rhltable simply cannot support this because it does not have
a nulls marker.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
