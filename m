Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360907;
	b=GXEQsDjufFqRoIfGhR0mZDRoRsR3cFARxAeb0YnCU4T5d2NiN97GLGtjQcVyNYikhNKh
	 TtvEyjvYGMNyRdqulhzk0lekA4MElInlbBI8DXAht0PL9KniGq5JmAc/DGfDBFUH1OHBI
	 ue/HB98Q1AxnUWv2z7bXNiqgB8qRUW5azFek04iKjDbQB/y827Zv04+E9dlg+NO9OrZR/
	 eAAmuo5W3jN7bvmHMXVjAdEHvDXNttzRKIIz0NO4vQKwFK7PrMeiZ8osVZUUCfZnjrw5N
	 IKGwT/pK12R2PhzflY0cUH+15OVNpf88BeB52dpFqOVsuXqEkB0BD90KC1qajI1y1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360907;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oLmRbT4sRSDUR2LxLZVmypf/dCmt5/kxXjIA/Z8ebhc=;
	b=X7JY+xk7l+gNZODuW2T2m4owwBs2Zwgr+2ZsB5TAQ/VMYceZao4yS3K8LKY7E5LtIzgS
	 kkHWJs9T/X4g61+41tC9F3lA9fW1PhI+5U8zQEb9FyIwgR/0BQpHcB3Htg/7RTlhYMXYi
	 JHtZt/qXXXw6pw4qVyGmP9n22QClK2/ssPjAfIICZWqlZy0eAOAccSAZ563ItyD1wr2+I
	 sOp7QjVZpeXe+fSvAW0x2L9gCp1Fpprd0ODifT3cekIbKCZBB98j2FQDphp8AwGdkeagU
	 rh3NLj074ffmfdHOL/jZRfOlbWBNMqnZbY/0eIp3PQWvab7d5P76Y0AWBYQjA2sH4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaLCQo8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0F7606A32C;
	Tue, 15 Dec 2026 18:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaLCQo8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06771F0156C;
	Tue, 15 Dec 2026 18:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360906;
	bh=oLmRbT4sRSDUR2LxLZVmypf/dCmt5/kxXjIA/Z8ebhc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=OaLCQo8aaVHIZ+XSpvPsd90xhxof0I0LYkNYR4EQnsXxBicTU9ZjG4qTofq2dlLbR
	 ZhVSE6JglBTnMFbfoRGgqryso2k9onf3pqm1Wq+an4oJ6E8yPP0Zp1yDncFUJmV3TV
	 Lq5mF2XaKbNCx9Tu02C2xGa+c1OiqPJ+F7yhtrQMFNTfRxaF18bOuKUOfXPcl6TyT8
	 qXVqRZvAZlqR7SBjpu0IVCZTaiYuSOdU9RpF4cr93zMFteEaeiWStaUKFMHUur1uvT
	 wOnwtRBcZXY5ME3jGM9D36yrSKe3EsNdblMEE5sUIeAXzP269LpC49HGOSguazmUrl
	 osT+vyeoJaiyA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 8855BCE0C3B; Tue, 15 Dec 2026 10:55:06 -0800 (PST)
Date: Tue, 15 Dec 2026 10:55:06 -0800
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
Message-ID: <3bd50b56-3e27-44f4-be7e-181be8056988@paulmck-laptop>
Reply-To: paulmck@kernel.org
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
> Paul E. McKenney <paulmck@kernel.org> wrote:
> > > rhltable_remove(C_rename) from b1
> > > // Entry is gone, lookup asking for C_oldname OR C_newname
> > > // won't find it.
> > > swap(chain->name, trans->name)
> > > rhltable_insert_key(C_rename) -> b2
> > > 
> > > Where in this sequence would a synchonize_rcu() help?
> > > 
> > > I don't see it.  I'll check if this can be resolved with a sequence
> > > counter bumped during chain rename plus retry or fallback to a list walk
> > > (chain rename doesn't change the chain list, only the rhltable) for the
> > > readonly dumpers / get requests.
> > 
> > The usual reason that synchronize_rcu() helps is that it prevents a
> > single reader from seeing the entry in both places.  Instead, a given
> > reader either: (1) Sees the element in the old location, (2) Doesn't
> > see the element at all, or (3) Sees the element in the new location.
> 
> I thought 2) was the issue.
> 
> > Without that synchronize_rcu(), a reader might find the entry in its
> > old location, be carried by that entry to its new location, and then
> > miss everything that followed that entry in its old location.
> 
> I see, so it narrows the problem down (can't find C_rename while it
> hasn't been re-added yet, while as-is we could also miss a lookup for
> 'foo' when 'bar' is relinked to the 'baz' location.
> 
> I'll add a seqcount_mutex_t for this; the rename is rather esoteric
> case, readers can read_seqcount_begin() and fall back to slow
> list walk for the very rare case of
> "got -ENOENT-while-parallel-rename-in-progress."
> 
> I think that resolves this completely, including issue (2).

From what I can see, that would take care of things.  Caveat:  I am not
all that familiar with the code in question.

							Thanx, Paul
