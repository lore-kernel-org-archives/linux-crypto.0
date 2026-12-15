Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325408;
	b=zFwqLSE7hqkzU089X/UbqYpdqT65nkhfC8gdZ+D62Dz5vxrGFoc2UnGhOU82FF0S+ydM
	 wPVRV5cxwJl9+yGyzmxb6Bl4Aub3rTT2Z+r/cqFtqkz2vRDLY656ayrgIIpzRBThPeqNy
	 OP57mbdsLLMYSQbOR0z72i8cNy5UIUAhR6LFuO1T48sVyJy1XlOX6Vc9ZbSO7TlHEBtbI
	 Rt8IWOG28wfi+i0AGqbRRem5N6JMd+E+jV0uCHZgxu1FaMbDkVoMHf/xf5nlMssyFoFMl
	 ejxe6skTH6LKS1QDa157RprKO604ojQ+qCpqwTtnWIR5AaLs0/V+D93Fetl0HNLsEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325408;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=svnu5VigDwNjDGwITmiaRdJ7j9NeYYkrgSiSDU1M8so=;
	b=03x01SAafre1L2hp/SQ6UCyyNHgRs+FtQAha9GE8SLZ8ZxUYqDrYHCmo4oFGNxkPftX+
	 d12iTcNlwxHTrOLM9Zcsy5jzmdKqgJsq6ZfJNuBvmCEhG1UmdLTNdLZnKQfs0UQGnkeXM
	 4TvFYBc5BR4lbqKQnCB41mLBSh+dkVBJuEdyu+utDXfs2EHNN8UfKrQAwC9qsz6MpjMoH
	 Pbv7aGX4R5ksZJbWcqYPELNdOdxlGMgGgGl5koUl+uAvE8MmUOS1KKUWTi82uKYw78c+o
	 0pLd101aAweKq1M5sLcsi4J7Zfr0a0gU6HzZlz8D/je4JAEFkcaWDwJB3DRlycbrICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=AOWrdI6m;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E0F606A31D;
	Tue, 15 Dec 2026 09:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=AOWrdI6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=svnu5VigDwNjDGwITmiaRdJ7j9NeYYkrgSiSDU1M8so=; 
	b=AOWrdI6mnrg4YpcF9sdoI6EWYpSdFbdvyYeJkzj4Mx0TSRj+lUuu9GR71vX6zSmcC7ZBvTIfbpn
	vZRJDtrHnz95D4jkKrKi8xSYd3rU3FVC1YJ80kfvAXbxvQGF4xnCNb7G6ipM5Nk4GKYWjx6WkEL7R
	A65jn34hP/sMSZnCBUkgTxemVJlXolGD43/04X0Jue+Nf2F/Srn7IhEl4VilfiFG6evHZkNGiSAPG
	QMCf/KuaWpwLPeqIdoXtsvy6Yo+wZJ7g/PZq4HzM54swm1YCgUBfvrpm7Au+bgLtbPQl9CZVJbPeP
	0YZEfc418BVLLdQp7xUHRCqTsTPcdYVz2qbg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdORG-00000009PYd-3vGv;
	Tue, 15 Dec 2026 17:03:15 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 15 Dec 2026 17:03:14 +0800
Date: Tue, 15 Dec 2026 17:03:14 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: sashiko-reviews@lists.linux.dev, Marco Elver <elver@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Dmitry Vyukov <dvyukov@google.com>, Ian Rogers <irogers@google.com>
Cc: NeilBrown <neil@brown.name>, mt4022@columbia.edu,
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
Subject: perf/hw_breakpoint: Illegal reinsertion into hashtable without RCU
 grace period
Message-ID: <ayECUlpdbZSIAOCp@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <sashiko-outbox-270234@kernel.org>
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
In-Reply-To: <sashiko-outbox-270234@kernel.org>

On Tue, Dec 15, 2026 at 08:46:05AM +0000, sashiko-bot@kernel.org wrote:
>
> [Severity: Critical]
> Can removing the nulls marker check cause an out-of-bounds atomic write in
> hw_breakpoint via task_bps_ht?
> 
> In kernel/events/hw_breakpoint.c, __modify_bp_slot() calls
> __release_bp_slot() and immediately calls __reserve_bp_slot(), removing
> and re-inserting bp->hw.bp_list in task_bps_ht without an RCU grace
> period.  Because bp_constraints_lock() only takes target->perf_event_mutex
> and a shared read lock on bp_cpuinfo_sem, distinct tasks T1 and T2 run
> concurrently on task_bps_ht.
> 
> During a resize where old_tbl->buckets[b1] holds bp1 (for T1) followed by
> bp2 (for T2, which already holds hw_breakpoint_slots_cached(type)
> breakpoints):
> 
> CPU0 (T2: reserve_bp_slot)        CPU1 (T1: modify_bp_slot)
> __reserve_bp_slot()
>   task_bp_pinned()
>     rhltable_lookup(&task_bps_ht)
>       walks old_tbl->buckets[b1]
>       inspects bp1 (mismatch)
>                                   __modify_bp_slot(bp1, ...)
>                                     __release_bp_slot(bp1, ...)
>                                       rhltable_remove(bp1)
>                                     __reserve_bp_slot(bp1, ...)
>                                       rhltable_insert(bp1) -> new_tbl[b2]
>                                       (overwrites bp1->...rhead.next)
>       follows bp1->...rhead.next
>         into new_tbl->buckets[b2]
>       hits NULL, checks new_tbl
>       returns NULL (misses bp2)   <-- spuriously returns 0 slots
>   passes slot-limit check
>   toggle_bp_slot()
>     bp_slots_histogram_add(..., hw_breakpoint_slots_cached(type), +1)
>       atomic_inc_return_relaxed(&hist->count[new_idx])
>         <-- out-of-bounds write
> 
> Without RHT_NULLS_MARKER, __rhashtable_lookup() cannot detect that it
> jumped to new_tbl->buckets[b2] and misses bp2.  task_bp_pinned() then
> returns 0, bypassing the slot-limit check in __reserve_bp_slot().
> toggle_bp_slot() subsequently indexes hist->count[] past its end with no
> upper-bounds check, corrupting adjacent global .bss or heap memory.  An
> unprivileged local user can trigger this via
> perf_event_open(PERF_TYPE_BREAKPOINT) and
> ioctl(PERF_EVENT_IOC_MODIFY_ATTRIBUTES).

Awesome!

So Sashiko found an actual user doing something that is already
illegal.

You cannot remove an entry and then reinsert it into the same
rhashtable without waiting for an RCU grace period.  In the
unlikely event that the entry goes into the same chain, a
concurrent reader can end up missing everything else on that
chain.

But it is true that my patch will magnify this race 1000 times
so I will hold off on it until this and other similar bugs have
been fixed first.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
