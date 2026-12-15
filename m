Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346295;
	b=g0tm4LHAHZxpnahtaaasAuEpmfA6PV8SozOuZDw+TFcU/15jsabqcJAa+VxrsluAm17G
	 5lgr3ayJAfwBS1Gzef4nvaVopILTD+rfQk9Wv/tpQBNSfAylTo/Bc+R8n2gX1MJPKBBmC
	 PlOYyDNzk+pZykeOHaGSbSFXnzdpXuVShBnAy/zGufz+oAsnvkhX4pY1J50GIYssjiZQI
	 3rgCxvr8qZ4h9E2NOxcp0REGGhgSYeLU3vuewisDBU8hV1KtHp3fVK6YMRsDwXg2/Ju30
	 Xh7UQH5ahb9UF/B3cayepwPDG15hbWy5nAfBER6jM/lZDzfo099/02tO4bQ0j45o5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346295;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1iUwezAwMnywazrvX8TJRlP6V1UFp8caFoB6nyDSt9g=;
	b=XpCtMz6RLvrxH4Mwk02gRAX+5EerjICwTcDbz23c59tzjtbgVvUy7/frRXvXYPsFhYJt
	 bmOSJ5Us5qCyzQj7TaeFmVLmecjdHF1QeO5wb0WffzWEqpf5IiFN1QRm2TBGH31yb83wG
	 Eg15HLQSb67Tf50AJIYckeLvwLqvZxriIlPvdW6gsyJ5boFinA/hK/UA1phstCI0lx6cZ
	 04btWlH3PTuhOOj3W/9/A/hgfG0rsFpV4eUoA+d88x3J+63IZHtNL16eh8lPmoZreUcqh
	 fO6dl+QKu6/rzEM/CYV6UNVoEIA50SPR1YLhAEteOksRwsvbxETKr9iB40l1w+BmTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96854606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 14:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96854606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DCC7260844; Tue, 15 Dec 2026 15:51:31 +0100 (CET)
Date: Tue, 15 Dec 2026 15:51:31 +0100
From: Florian Westphal <fw@strlen.de>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev,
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
	"David S. Miller" <davem@davemloft.net>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: Re: netfilter: nf_tables: Illegal reinsertion into hashtable without
 RCU grace period
Message-ID: <ayFT6yHcVClppNif@strlen.de>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayEDZ35tX7MUB-3q@gondor.apana.org.au>

Herbert Xu <herbert@gondor.apana.org.au> wrote:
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

Not following.  How would synchonize_rcu help here?

rhltable_remove(C_rename) from b1
// Entry is gone, lookup asking for C_oldname OR C_newname
// won't find it.
swap(chain->name, trans->name)
rhltable_insert_key(C_rename) -> b2

Where in this sequence would a synchonize_rcu() help?

I don't see it.  I'll check if this can be resolved with a sequence
counter bumped during chain rename plus retry or fallback to a list walk
(chain rename doesn't change the chain list, only the rhltable) for the
readonly dumpers / get requests.
