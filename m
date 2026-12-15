Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357690;
	b=01jS9WRDBEb1e/88aDkDEA31a6G5wdcdOmfS2hKg8mHpW4wb98EOxMeHY0ecYFRfvhJt
	 V/xp6btNPu51sSJB9tkJ+rOHBY6E5hV+g6NdHNoAG/Nsaw4W6JXIKlZL0O6AuURnxxOiV
	 4f0OaLC+o7boatNQ6odFOQ0hzUicmLbK5i8QZzPj6iJJriGt1EthY6LnE73Xl7MoKZPq5
	 pAFI+3m2nDuEnUwkp1qLtSaWnpv6EF3hczqdZkCdb3LelyK8iuhA/HA7ghKVkcqQOPTRE
	 HTF+ABeS5AJRE2QGH+WbJAOlfq8XRmJo3Lk4Olq1VhcGKNoA3bwJUzWotoRnGyZR3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357690;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xuvCrIocI4BJ8SFHNV8v3QLmtPVmKNe6L7U1UiPH2K8=;
	b=YXW3l98eQtEfUnuozvFN45MxEGLkBu4R6HoK7I/o8I7xnwwgAcXknLI6ECZq7zMhhEhI
	 ob7p4oVzqAI5tUiimPJY+eGOpiTz8zpjCfl8GhFwDmJ3WuhGqr0ly87nYJUzCQpx22UeV
	 AIVdUHnPnjXleW240/QadL9jX8+Cl8eUhs+TZOSW9bN3OCPTd30UMpX4Hyf1rNjo3ipmd
	 nD3eejhIYC7Cs1OeOkMXi2y6UjTihgreqjPu3/oCmYnV2jgXjWEBlfvTFA4tTl2sDzpC8
	 /j00OdQkTc3hghfeADa0sB9yNCYQdnprLKC1KjuRa6eqdyyDS7ZoZbEWJmzJ1ddJmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEDE606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 18:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEDE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 46D0C60844; Tue, 15 Dec 2026 19:01:20 +0100 (CET)
Date: Tue, 15 Dec 2026 19:01:14 +0100
From: Florian Westphal <fw@strlen.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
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
Message-ID: <ayGAasH-MOW2J7Oq@strlen.de>
References: <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
 <ayFT6yHcVClppNif@strlen.de>
 <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>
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
In-Reply-To: <8a824877-1e18-4995-80ea-5a9ee602eafd@paulmck-laptop>

Paul E. McKenney <paulmck@kernel.org> wrote:
> > rhltable_remove(C_rename) from b1
> > // Entry is gone, lookup asking for C_oldname OR C_newname
> > // won't find it.
> > swap(chain->name, trans->name)
> > rhltable_insert_key(C_rename) -> b2
> > 
> > Where in this sequence would a synchonize_rcu() help?
> > 
> > I don't see it.  I'll check if this can be resolved with a sequence
> > counter bumped during chain rename plus retry or fallback to a list walk
> > (chain rename doesn't change the chain list, only the rhltable) for the
> > readonly dumpers / get requests.
> 
> The usual reason that synchronize_rcu() helps is that it prevents a
> single reader from seeing the entry in both places.  Instead, a given
> reader either: (1) Sees the element in the old location, (2) Doesn't
> see the element at all, or (3) Sees the element in the new location.

I thought 2) was the issue.

> Without that synchronize_rcu(), a reader might find the entry in its
> old location, be carried by that entry to its new location, and then
> miss everything that followed that entry in its old location.

I see, so it narrows the problem down (can't find C_rename while it
hasn't been re-added yet, while as-is we could also miss a lookup for
'foo' when 'bar' is relinked to the 'baz' location.

I'll add a seqcount_mutex_t for this; the rename is rather esoteric
case, readers can read_seqcount_begin() and fall back to slow
list walk for the very rare case of
"got -ENOENT-while-parallel-rename-in-progress."

I think that resolves this completely, including issue (2).
