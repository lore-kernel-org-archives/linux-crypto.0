Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515269;
	b=vB9s+Ltso5WmhVSjaxYM62t3icbsLzCgNY91LwIiCFyjrCStJP7dEFg3YbgPzMg/7y42
	 2KbNVXmMBBe5yKm21+/9jQzEGtJAivVqmpv530flAtDhhRM3HDHk4ePZt5KGO/izkR38x
	 pYdPIlMsKxVSrEdBT/FNBDn4Sa7sQOrQsMN4lGsiPQXD2LXHThniSHZBCJrQW4wW/IP0w
	 1t6LqGq98eIUMQE9QR1ZbJ5NytJJR3do73lv56z0/c89DIBPxlFYLcCvdgJDk4nJsWC0C
	 tqKkO8UXes2YKGOwKsdi7Zf6047F1FKRa8WVporL7yr0VxIVqtmNTUY6D5/kZDxxp+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515269;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SD1x0JdZ4Ve8eq7ZyzSbbfl4yStiIongJ7tiJlitLNs=;
	b=duY6z47pgt6WBiZmDGm9gjGD09O9CyMCR8bQBit2AuHbpdJZWNrzcRFrY8HsstvTUkP9
	 W3XbSbXvTHMMHrNsShdcVDomVeVivmHgjxDnag09CuYd7F8K4aXMOjFHsQg88MYTxTMxT
	 XBy6+G6Y0z1kM+8HB1S+NE5ujSi3I+UVGlbBrIhulSEejYNktkYRGrIndp9dWgyf140u8
	 OCnAcHUE83ImDyQJ52zTdollwX55Up8PJkPvjHjR3ikGDVjXRkFhI56v19CaCB7DthwCB
	 V1VviZQxxFcdt2jlfdv/i+hbTZ4BvyhCe8I57XeTbqOaWF4BGcJ3ReOmymuTON6KyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF50606A323
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF50606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id CEE5260344; Thu, 17 Dec 2026 14:47:39 +0100 (CET)
Date: Thu, 17 Dec 2026 14:47:39 +0100
From: Florian Westphal <fw@strlen.de>
To: Herbert Xu <herbert@gondor.apana.org.au>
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
Message-ID: <ayPn-1yuQsbZpXAl@strlen.de>
References: <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
 <ayFT6yHcVClppNif@strlen.de>
 <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>
 <ayGAasH-MOW2J7Oq@strlen.de>
 <ayINQS9Q65DTLA0G@gondor.apana.org.au>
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
In-Reply-To: <ayINQS9Q65DTLA0G@gondor.apana.org.au>

Herbert Xu <herbert@gondor.apana.org.au> wrote:
> On Tue, Dec 15, 2026 at 07:01:14PM +0100, Florian Westphal wrote:
> >
> > I see, so it narrows the problem down (can't find C_rename while it
> > hasn't been re-added yet, while as-is we could also miss a lookup for
> > 'foo' when 'bar' is relinked to the 'baz' location.
> 
> So in general rhashtable has never supported SLAB_TYPESAFE_BY_RCU.
>
> IOW we have always required the users of rhashtable to ensure that
> there is at least one RCU grace period between removing an entry
> from an rhashtable and re-inserting that same pointer address (it
> could be a totally different entry) into the *same* rhashtable.
> 
> We did have some support for re-inserting the same pointer into
> a *different* rhashtable but that apparently was never used.
> 
> Also, even if SLAB_TYPESAFE_BY_RCU worked for rhashtable, for
> rhltable it simply does not work due to the embedded inner list.
> 
> Since this rhashtable feature was unused, I was trying to remove
> all the complexity for it (nulls lists), which led Sashiko to
> find these two existing users that were using rhltable in this way.

I will remove this code, the delete and re-insert after swap
will happen on a DEFINE_HASHTABLE(), not on an rhltable in
the near future.

I will take a bit because LLM reviews pointed out older,
unrelated issues that need to be resolved first.

> To re-iterate, you must not remove an entry from rhltable and
> then reinsert the same pointer address into the same rhltable
> without waiting for an RCU grace period.  The inner list used
> by rhltable simply cannot support this because it does not have
> a nulls marker.

This only used an rhltable because of automatic sizing, this
never needed paralell insertions or even async grow/shrink, all
adds/deletes happen under the same mutex.
