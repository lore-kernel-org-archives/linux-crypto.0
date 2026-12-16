Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439773;
	b=VM0E8dFNY45FsST3RES4IQoMcRpo4ufaYUWX8S+ZhT3+fsI3idPPhb3PClaWEJylq7LP
	 HqQjGIapqDvTMYhfsb0gVmw6jQXQ8ZcEFwQvXTOwPby63q3y56T8OkyBYqI5IvqheLbkS
	 MCKjbdKGl7YQZ+7z35uHfa9ovH7Pu0x57E96JI92RHm6K/hMbqAvioEdAe+zBLszmNi8E
	 hO2kgpL7Hi15NBgPnTJGpQBQuSX2O98eV+rF8tLz+Dk2lR0qol28pvHATgugu00a2XEEX
	 W75dOzzDHFvzGYE+5c9NLOTnGTrk898nQ3PO++Qor3Kk3uN5nl9loWEVPDXh6zAYBhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439773;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gZj4L1384Qp4EeQIMWnw3zqAdsvZq2FYbZ5V0W6y0co=;
	b=KNjYNkIKZITKK8igYjQ4guQ6seoLjeLjcNUHEBMx0yf5nRmk7lV16TYsD9iGJ8y4xx6o
	 r2ERWoLUA9kkELT2lPw+4Jq2AomDQkrXFD4H0OJ69PldsFTjKjAKGsckqyB6AIRhTb30C
	 I1HzbLK70LHGAYx1Z98lB8DA4zglBQCb4CEI+7kpVN22MCrHzYSX3R/gtR7ha1O1lhMs4
	 h2Jw4IEH/gvVOIdL3VpsbboBtjrOTexnxL4ODprKACOq3i8UFe7AgVaeAwEv3uCVye6Md
	 5SnVE4pExH+XaXIlRub5PkvDK4nHSLlQ4yHO8Z28/Tg61eHkQjq4HYY6MVV8afirsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un+f61T2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCCE606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 16:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un+f61T2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6070C1F01567
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439773;
	bh=gZj4L1384Qp4EeQIMWnw3zqAdsvZq2FYbZ5V0W6y0co=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Un+f61T2Pl92k0evB/Tg1V4RtT1D4mDoWdIfUcJbZfxa2/q9RtPSj3HUjCN50rFvs
	 xiU7ZEDVw7guAoCM0YW9mjA6Sri3Kc8irwejAC6vIZ1FDpkRF2k8vOKyl4YyREu2WC
	 rMSLwU8/OATMqU1YKQl0nMJoJDEjV631/pfYmlvh6CfpWBLo4eXFrfLbpy3n+8g2eU
	 QDGibTYbM+l2UkuO9HCZZ+WT+QPX1w1maaWeyamLNHym2Tq4b6yjLRcK+duXiKQG3w
	 mpuAK/K2zS3qeGwq3MUP5wd2DCzTcj3pQ5nr07ilR/bwxPGY66gLnOvyEPtvuZGXrv
	 vHT7k2KM/RRug==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so3082375a12.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:49:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkDcuUUQNdbmQOXsRjY+oX/XI7LTE9X3F82Gnog61yJVZfKkMre+eT0j8kjzOOQHGY2CCypXX/JQZdwsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE77OQlY8AdBBV2jayMyW+lG+giKHKpIxxEZjXgfgweK82Noyz3
	hSe8SnKsLdHQf+shy1i5wu+f9X/tPSycepWfjOEsZaGxAUYcc/IDg/t681FKNj/5NlsUJ63On+z
	Gn8vBRaHWexIZ/2qXvD5/DfRf3n2d5x8=
X-Received: by 2002:a17:907:94c5:b0:c55:8652:d132 with SMTP id
 a640c23a62f3a-c5675015584mr228416266b.28.1797439772315; Wed, 16 Dec 2026
 08:49:32 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com>
 <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com>
 <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com> <20261216025221.14837-1-lianux.mm@gmail.com>
In-Reply-To: <20261216025221.14837-1-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:49:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP7eMZVELAKiywPchMApeUocZoDgNRy=d8XY=gHBEVUUg@mail.gmail.com>
X-Gm-Features: Aa3M54obkeWE-qOLMX4umlt437pcJmhMFYjUwSMHM2EXUYp-r3HChL7C9vd5OK4
Message-ID: <CAO9r8zP7eMZVELAKiywPchMApeUocZoDgNRy=d8XY=gHBEVUUg@mail.gmail.com>
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
To: Lian Wang <lianux.mm@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:52=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Dec 15, 2026 at 11:24:29AM -0800, Yosry Ahmed wrote:
> > It would be interesting to see how real data from production workloads
> > is disturbed across classes.
>
> I suspect sandboxes running similar workloads often have anonymous
> pages with similar data layouts. With zstd, those pages can compress
> to similar sizes and put a lot of pressure on one class->lock.
>
> I'll work with our sandbox teams to test this on production workloads
> and compare the distribution of objects with contention per class.
>
> > Do you mean collect the data statically, or dynamically shard classes
> > at runtime?
>
> I initially thought picking one class to shard at pool creation would
> be enough. That's what my prototype does today.
>
> What changed my mind was a test where four classes each held about a
> quarter of the objects. The 1568-byte class accounted for 42% of the
> sampled lock acquisition time during reclaim. During refaults, the
> 816-byte class took the largest share at 50%.
>
> So yes, I'd like to explore adjusting the number of shards at runtime
> based on sustained contention on each class.

That makes sense, it surely depends on the workload.

>
> > [...] However, sharding classes like that will often come
> > with fragmentation so we need to take that into consideration.
>
> I did see extra fragmentation. For the 288-byte class I mentioned
> earlier, four shards used 40 KiB more than the minimum needed to pack
> the same objects into one unsharded class. That's just after the
> initial fill.
>
> In a separate test with the 32-byte class, I started with 131,072
> objects and repeatedly faulted half of them back in and swapped them
> out again. On the 12th pass, with 65,536 objects still in zram, I got
> these counts of 4 KiB pages (median of three runs).
>
>                              1 shard   4 shards   Difference
> Before compaction                822        953     +524 KiB
> After explicit compaction        512        514       +8 KiB
>
> The gap varied with the access pattern. Across all 12 passes, the
> median at half occupancy was 1,024 pages in both cases. I haven't
> measured the latency cost of compaction yet.
>
> > [...] I would honestly
> > start by looking into the current locking schemes and if they can be
> > changed or optimized to get similar results without sharding.
>
> That makes sense. I'll look at the critical sections in zs_store()
> and zs_free() first and see how much we can gain without sharding.
>
> I'll share what I find as I go, including any early results from the
> sandbox tests. I'd be happy to compare notes with you and Sergey
> anytime.

I have an RFC out that batches class->lock in zs_free(), maybe check
it out, we are looking for extra data about how often a batch would
have objects in the same class in production workloads:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/

While looking into this I vaguely remember checking what operations we
do under class->lock, and I think perhaps some things can be moved out
of the lock, but I don't remember and I didn't look too closely.
