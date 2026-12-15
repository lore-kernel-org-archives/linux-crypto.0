Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335794;
	b=NnAumGBjbF5My0Gjmb1R9ZnQINptW9oUyP7HOS4A56gOHMRNEIuGSZMKoQzlr1zdVJLA
	 zgYj/K1SN00m6y+laJ1E4Ng1d9PlVK6mpcSzpwe3ccSrKNs3UF8QbzzOoPRpR5IO3TXj4
	 drmgPm95A48I77A3H2jwnBjmDsc9nUH5UMCmkXxX4DZCT0uZCWXl9Vf7PvAeYRiNdOMOy
	 NSK+AC8uvLh8hb6uV8hVVNhLAq93/4+pmqYjfIkW4RZxaWTw8G2DdvDp4YSm9/y8Xn/Om
	 iUlZv7fsTxpahbE/EEPhkdqJYGcFVqeUw17uh5+VaV5ATSN3ZGCsEs3ZuVTJq2oAovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335794;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=XpRZbN9c6vcYAqygtaEhakq8754loTEyc/BtlByGla4=;
	b=kOKUQbxzifesSjibVMghdtMImbQcbDgnzwbRAbPqV/dJyRRoVE1ftAt/0Q3XvtHpvkPx
	 WUb6yKn05TVQrgDKOCl+YKzcyMtkUD9A1+r2HiLeEF+NepTfTdvYz3+WtuxffjtRMXp4h
	 ooEfuoHgtfLY+YVi99Y6L1oPWxiFzg+OQZNGPevfA3T9pTnRnAUO5vVt4NVt4A8IaHbk5
	 47V3Ep7anYFRHFBoEhCLPEy22xUWc3i7px2T8Q12wmvJGasPu8Uj+T7H6iIhgpsHXVe99
	 x+FxWpPXBShsr73boQLACOYVFbDXznIYMxU+eh7ncLuEoDgQGtBqzG+ahrv+tqYJjLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FDlCj9ZE;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 788FE606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 11:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FDlCj9ZE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797335792;
	bh=XpRZbN9c6vcYAqygtaEhakq8754loTEyc/BtlByGla4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FDlCj9ZEULjdPN+mN42VLw866Za1UmQgnmT3JcKNTi5WkCsUIKgxasXUnewr2m6xN
	 4ic6m+AYqJWASorPHjWkS1VybeAN8FisDAFwpclybNsmDROdAKmO+nKhQbIGC8ZyUz
	 Z6UrUsEfG30h02RVjlxYSRSuROiv407vnb+McB6fkE8IO4ci41kJ0tnZ7y4mUwUZk9
	 daF/siEmy7Xz5sGPllvVbAczs5zWOShOjtn1ehEUDESGnIxQu7ND8u5e3eTqvxZ3Gz
	 KiECBEbAElgpGJ+C2Sp7TdJxr2Rn2SVPL/nBVYNQ7gJMz8laxI7qtLrNd+klI80RBZ
	 GrAJON5W6hTpA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 3A5936007D;
	Tue, 15 Dec 2026 12:56:32 +0100 (CET)
Date: Tue, 15 Dec 2026 12:56:29 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, Florian Westphal <fw@strlen.de>,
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
	"David S. Miller" <davem@davemloft.net>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: Re: netfilter: nf_tables: Illegal reinsertion into hashtable without
 RCU grace period
Message-ID: <ayEq7eqc6_ivHg6f@chamomile>
References: <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
 <ayEDZ35tX7MUB-3q@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayEDZ35tX7MUB-3q@gondor.apana.org.au>

On Tue, Dec 15, 2026 at 05:07:51PM +0800, Herbert Xu wrote:
> On Tue, Dec 15, 2026 at 08:46:05AM +0000, sashiko-bot@kernel.org wrote:
> > 
> > [Severity: Medium]
> > Can this also cause lockless nf_tables chain lookups to spuriously fail
> > during a concurrent chain rename?
> > 
> > In net/netfilter/nf_tables_api.c, nft_chain_commit_update() handles a
> > chain rename by calling rhltable_remove() on trans->chain->rhlhead,
> > swapping the name, and immediately calling rhltable_insert_key() on
> > table->chains_ht with no intervening RCU grace period.  Lockless RCU
> > readers such as nf_tables_getchain(), nf_tables_getrule(), and
> > nf_tables_dump_rules() traverse table->chains_ht via rhltable_lookup()
> > without commit_mutex:
> > 
> > CPU0 (nf_tables_getchain)         CPU1 (nft_chain_commit_update)
> > rhltable_lookup(&table->chains_ht)
> >   walks bucket b1
> >   inspects C_rename (mismatch)
> >                                   rhltable_remove(C_rename) from b1
> >                                   swap(chain->name, trans->name)
> >                                   rhltable_insert_key(C_rename) -> b2
> >                                     (overwrites rhead.next)
> >   follows C_rename->...rhead.next
> >     into bucket b2
> >   hits NULL, returns NULL         <-- misses unmodified C_other
> > 
> > Without the nulls marker retry loop, rhltable_lookup() stops at the end of
> > bucket b2 instead of retrying b1.  Queries for an unmodified chain in the
> > same bucket as the renamed chain then return -ENOENT or omit rules in
> > nf_tables_dump_rules().
> 
> Hi Florian:
> 
> You are not allowed to remove an entry and then reinsert it into
> the same rhashtable without an RCU grace period.  This can cause
> concurrent readers to miss entries.

I'm lacking a bit of context, it it _only_ that userspace can miss
entries, there is NLM_F_EINTR and the ruleset genid.
