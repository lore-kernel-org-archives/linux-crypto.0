Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356360;
	b=SLVc2tbOqRPz5SJHUoZK9mi53v4sPcj//QR/XWk0e6bem+vCjb8XMDU0GO6YE9/SDJjN
	 HELBv2YSW4gaKcH9gxLaBh8CDmeooLRh35yRdomaDe21dzG6RCcj7UboeLz5LXmjmp94a
	 PYxL/OEoZQmZ/WJROvWcsTxSe9WbYI5ZB7YNkzQY43yvLVuowJxAmJRW9CN74GF4pqsQQ
	 pC2GlU70cXAY+UM5B96iRCP0gQ+iADOycLieNwApctpdkEtQyIXGUZYqa1B5nyDQFxgvf
	 hADthSftSoIaDjnVl2HLS1gnI4PAy8ZEChLR7TRtb4O+8kH411nf11pt//UWjUIaOLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356360;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=uSpj2ZVJZLT9xwxyX2HGJX59ccSe5kvqqoJTm+5ViRA=;
	b=EkSvPWK4Gjod4LAJ8A124f4wEjMfoaIJIOeK2jDT/VRz4b8WCTDBs7YtVRCUAFROjdF1
	 cuOSnFYqIJftRHJwY4zi1HE/mc5qLlc7br6xIxovdixbuRJzRJ9yfgWRoNWVXbAXhxDZK
	 veZfecq/cl1KgcOM5zvEO9HtdRadjsaKK3U2LGXDS2wUrjh/GpQaswl+t/V/ZbOWDfFyb
	 Hq4JsqbR97wF+QdJ12KHniLAROlz3qKjxpUM4NkEnDsxmwhmDuHRLyaarilgZcsglWkft
	 YeT9iTEfypPTd/8TZIG+aY2CkfpOgLvcFzDfVHPsaf5mV5ViwM6CyjZSi+i52eNW39w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtLH3OoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AC2606A31D;
	Tue, 15 Dec 2026 17:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtLH3OoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2B61F00936;
	Tue, 15 Dec 2026 17:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356359;
	bh=uSpj2ZVJZLT9xwxyX2HGJX59ccSe5kvqqoJTm+5ViRA=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=DtLH3OoQyd6x/7XMxYK0LENwoKxXbysnwAx19Fo8rHE7VULLmK8RA9rMy3rVEvdrL
	 FlRsLcBm+RpFD7TotnK/FptFF3QzQjFDCT4fRsfj+smuAL44MHpBq/1TfCGPk/22pD
	 tlTnkV105c8nJsy668XUEEk5JZDfF+9uTYtIQ6jOqNPlDn/WJNZOlKghozlt0JFLwG
	 891bomLrG3rcDONcVyTqPwkjSS5wqahiqJPCMprcL5AcLp7+z3Td4FQ18yS3DJiPCn
	 gJ8gIdAafSihPRt8AX5FAk32RzuC1LQpbuF+YOctfEQkXSpFIqYRZNkGHbzRFwbMod
	 M4Q7MXljRxTNw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 9EC16CE0C3B; Tue, 15 Dec 2026 09:39:19 -0800 (PST)
Date: Tue, 15 Dec 2026 09:39:19 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Florian Westphal <fw@strlen.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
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
Message-ID: <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
 <ayFT6yHcVClppNif@strlen.de>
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
In-Reply-To: <ayFT6yHcVClppNif@strlen.de>

On Tue, Dec 15, 2026 at 03:51:31PM +0100, Florian Westphal wrote:
> Herbert Xu <herbert@gondor.apana.org.au> wrote:
> > On Tue, Dec 15, 2026 at 08:46:05AM +0000, sashiko-bot@kernel.org wrote:
> > > 
> > > [Severity: Medium]
> > > Can this also cause lockless nf_tables chain lookups to spuriously fail
> > > during a concurrent chain rename?
> > > 
> > > In net/netfilter/nf_tables_api.c, nft_chain_commit_update() handles a
> > > chain rename by calling rhltable_remove() on trans->chain->rhlhead,
> > > swapping the name, and immediately calling rhltable_insert_key() on
> > > table->chains_ht with no intervening RCU grace period.  Lockless RCU
> > > readers such as nf_tables_getchain(), nf_tables_getrule(), and
> > > nf_tables_dump_rules() traverse table->chains_ht via rhltable_lookup()
> > > without commit_mutex:
> > > 
> > > CPU0 (nf_tables_getchain)         CPU1 (nft_chain_commit_update)
> > > rhltable_lookup(&table->chains_ht)
> > >   walks bucket b1
> > >   inspects C_rename (mismatch)
> > >                                   rhltable_remove(C_rename) from b1
> > >                                   swap(chain->name, trans->name)
> > >                                   rhltable_insert_key(C_rename) -> b2
> > >                                     (overwrites rhead.next)
> > >   follows C_rename->...rhead.next
> > >     into bucket b2
> > >   hits NULL, returns NULL         <-- misses unmodified C_other
> > > 
> > > Without the nulls marker retry loop, rhltable_lookup() stops at the end of
> > > bucket b2 instead of retrying b1.  Queries for an unmodified chain in the
> > > same bucket as the renamed chain then return -ENOENT or omit rules in
> > > nf_tables_dump_rules().
> > 
> > Hi Florian:
> > 
> > You are not allowed to remove an entry and then reinsert it into
> > the same rhashtable without an RCU grace period.  This can cause
> > concurrent readers to miss entries.
> 
> Not following.  How would synchonize_rcu help here?
> 
> rhltable_remove(C_rename) from b1
> // Entry is gone, lookup asking for C_oldname OR C_newname
> // won't find it.
> swap(chain->name, trans->name)
> rhltable_insert_key(C_rename) -> b2
> 
> Where in this sequence would a synchonize_rcu() help?
> 
> I don't see it.  I'll check if this can be resolved with a sequence
> counter bumped during chain rename plus retry or fallback to a list walk
> (chain rename doesn't change the chain list, only the rhltable) for the
> readonly dumpers / get requests.

The usual reason that synchronize_rcu() helps is that it prevents a
single reader from seeing the entry in both places.  Instead, a given
reader either: (1) Sees the element in the old location, (2) Doesn't
see the element at all, or (3) Sees the element in the new location.

Without that synchronize_rcu(), a reader might find the entry in its
old location, be carried by that entry to its new location, and then
miss everything that followed that entry in its old location.

One way to avoid this synchronize_rcu() is to use list_nulls.h, so that
the reader can see that the entry got moved to a different bucket (and
thus retry the search). In addition, make sure to move the entry to the
head of its destination list.

The advantages of using the synchronize_rcu() are: (1) Readers don't
need to retry, and (2) Readers are guaranteed to reach the end of their
search in finite time.  In other words, this is the classic tradeoff
between read-side and update-side overhead and latency.

							Thanx, Paul
