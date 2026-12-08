Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709751;
	b=FsA+D1wSnAr3S+7Wboqb2xvwTGcguib0cXUeQWlO/h2c6oQnNDNKyCqw++He92y+wo8G
	 YS2KPTfh9GbG3wfMMkTgdohGsWVJk2Tk3jUIZnvHqHDVcMGkUBC/GPN8nIUxZ4BANm/Xa
	 PU1hvlrz94YyJPGxbWWtiflF2pbY5GOWlyLdgMFSQdwIx/nw/Z7hS5XjqkhAGo+glfYog
	 tjZrCV2AJVzAm1wekysLelNkhh3GbGt+eAnGEokdWC60OvbBT2zrYvhImDYW9j7IyGemu
	 XFI06SBsHouB7rOGlhxXFeSb4Xfd8fjWelWgwQEBPqBdj0+ivFvscld9hYebPs5UwLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
	b=xmEePxNLK2Ev8ga+A8gS7e749PCYTxeI1ZZGkejNbdxBwPKOsw6MXciD5Zerd0rLkEZp
	 oJR5J6GH+uytLcoEYtl96fADCAHDgfkYf2CD6w4vgnXCPBG0AzNiCU1E7FUhjipR4fahC
	 3GKEU7GMeCdptSnLcL4RYTkYohSRhpsnxjpFONNyogZc+7W5fciV8NWA/BAOl+NGZk2fv
	 F8DQtinXzDKCVAww4qHXjWTu8xP/n0X8OTWimmfxyBFdyoYYeVgg4V10XOcsLhq89G6hc
	 mbRN8nIl9cBdpLn6Ayrn7uZsa2M6K/yLnq9BWjyqCPa6ad30q+/jR0N3xquyWo4IRYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF16606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c37939f91fso518344e87.0
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:02:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709744; cv=none;
        d=google.com; s=arc-20260327;
        b=g4FBlb/0KOhB9dZBey+B5OIA5LosgyuaO3EWMUjHCPzjT2AClzMlf/I2pgQWk+h3ux
         n+x2vFXui4wQIzFbSwz2nf+5m1baRYPoDqGC+YnofFCdNA44kwgsFk350eVH7kVHd3fw
         NVf4/COOtIj8YQElUGviFBcRT8WcRfB8S2lEIzPFFJK7GIg1Ibk23PaMnjv3GTYksDAA
         JlCebwGgnaFHiWVF13pOiNnvA+XHBF9dgubGq4P342LKgXz5BVi/c2wUgYV6LW15kc8/
         QiSg+Y7PmbqvgqmwQ1dOqLEAR+5fxDWHAFBurjFLVISvm1GFLt1KBS8HXTgGi5LMVNHr
         2+Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        fh=7JslmD3nR0YxnE6s5D1tEqOqojcOb8OE8sxiCBQQH94=;
        b=XhqDtuWUDUR+XO353gY0g2vLorTM79K3Rzf14+KAoQm8WFR6lvK3/96N/DLyTDCt8X
         WOQXgSUfOutMUjhBtrbqu1iQziazpWFt34UZlNf1gL9482EoRW2wWVs6trnPYQ+8F3Je
         feJFluzSbiHbsn10/Gt39m+x1P2c0TmJxg0WdqWx0/MOqjQTo3Law3CiRMO1Sf39UurB
         B7TasOYS3gEPCeyXPUMCtt9vHs/xuDzMle+YSOLTSNhRVSeKbziGtvhEmy4negBLmaGT
         PeC0zjp3gU9idIOoxs0m5RBjdYDb2l/sZl1cSAI8kGtA1fIO3Vor4llt2MBHnD7NP9W6
         oWrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709744; x=1797314544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=z6TalshREI3vImLpC1ushB+cM2m2TrhtKZjf6j/Qp7PbUf1wU4slk9fzqn5pNkjhtA
         XhXvwOChS9OsfmANjeHnzvGwmWLjZJMidc1E4/cVIBedp7lQtuZEntgnFKvR2mlU25CY
         P/gt9doL2IkIKIBrK7PsqXEqRVshLNa28w7a4N6KS2pvK4r2TYebC3wekrGsnrou2XVx
         WuTHiukSBrRapxOYdbj+Qn/G1GtJRlYeUE67aQuAKGDfm5gY+jmxZTnVKqzZBxh8KDUm
         btgmyk4rNZnhIovZDSNUh/V1X0OzIsr9dL9SwllshNSox5Vh6CJ6Unh7e5okc2a68wDz
         vBMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709744; x=1797314544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gqw8/HOemVBS9GomXrl7iAj7k3riBdy0sCH5nfAv+Fw=;
        b=ry2+Hgm15n1GElwoZcL7N7wEhD5wPtgN8MqypOLdJsYsaQJUNehYeGr709/q3zBu13
         Fplz0TSZtE++d7LK9+FrrWLW1fAkokW9C8iDO8xPMyPJgaAW5ChI5Y5NEK4NDH9z34yO
         0c+NFvr+y83LeaOSk8a4bylNno8V7w4CN6u7uqcCLT8lvXi2Ea1Qx19qb/hauLJi/zsT
         uIymevEE/WBag3El7xAr5HYCY7/7pgF0IRcbsLR61Zw2KQIIJXY8tr3d0P6gdtOYAvr1
         D88SEdIOkxPLxOPoN151jJwPHoOHSxvvu8o4rbmTj4LCqA7jNBf6vvsYrwG3cbLPbBDQ
         6Few==
X-Forwarded-Encrypted: i=1; AL+hErE5FWvnPMFMzFHRog7W475rjS8DS3cofGcBAAEkPSsbqj6eB4IyK4/X3LLLahYGGK2Fno/mCyMQqwYQx9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbh8SrI/x5mcgB2luBks7Etv6oP0d/iXHDLRmSrlms5aDXC2g1
	W58RKw1fXOs9UlNkaA0sJeDgAekUWkccSnfTNYsuBP8zM8oxWvut1aYRTDYZaTRJrljf+c2A6Qp
	C/4w/CxJ03nj19wWO5644nftgwTPu7OE=
X-Gm-Gg: AZFdTZeBVy7Ime+1YJjaQMidxpWF/ShyxLnwE0SrriYS+ZSp9mgLJJTY0lD+bm6KsiU
	tRdtKGF4E5R7ahZhoIxc4oMa6hhk3ldRb3LAthOEjwxCiB9XUOip3v4sr2U08Os7mWKQ12ax4z1
	MwfL3nZf0E1Mgfl7u9nNTvwaFzljfzcxirYvy4mYpmOR+wwjlo1ykhE34S3qbel/2/7ht0feU6p
	4xKHmClhIMyrtzeISjFfz24dhqxT71BCrCSMi/ER0fdb6yEZ74Yh24ZFRDj1regFQglFue5viFX
	W77qnIofkVb1gqdCWBRWC8cXnsVjI+ISo1nMt+da8AXA3nnBQK+3K142YL7zXsl9Tm2ZTs9qhA1
	A6/d28hCXqDI6z/ynWQnZLrhf5wscGC9irxPW
X-Received: by 2002:a05:6512:1587:b0:5c3:9c32:696a with SMTP id
 2adb3069b0e04-5c3a9000fe7mr307945e87.32.1796709743740; Mon, 07 Dec 2026
 22:02:23 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244914@kernel.org>
In-Reply-To: <sashiko-outbox-244914@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:11 -0800
X-Gm-Features: Aa3M54rSQINrK_PQeDS1c7CgphRHnr-mT-XS5AfeIpY0j0sP2z25d_-gLvDE4gU
Message-ID: <CACpmpofMgYc6_ziwUM_iccVPYyK+Ubf98Kd3qVXX=By=FqBY1A@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: unconditional memcg walk in zswap_store() on
>   compressible folios
> --
>
> commit b0a698a16636e6d780852601de469cf0d0c4e0bf
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
>
> This commit queries mem_cgroup_zswap_writeback_enabled() once in
> zswap_store() and passes the result down through zswap_store_page() to
> zswap_compress().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8dbb..c0c00696599b1 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, lo=
ng index,
> >        * to the active LRU list in the case.
> >        */
> >       if (comp_ret) {
> > -             rcu_read_lock();
> > -             if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> > -                     rcu_read_unlock();
> > +             if (!wb_enabled)
> >                       goto unlock;
> > -             }
> > -             rcu_read_unlock();
> >               comp_ret =3D 0;
> >               dlen =3D PAGE_SIZE;
> >               dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
>
> [ ... ]
>
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
> > +
> >       for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool))
> > +             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> >                       goto put_pool;
> >       }
>
> [Severity: Medium]
> Does hoisting mem_cgroup_zswap_writeback_enabled() into zswap_store()
> add an unconditional cgroup hierarchy walk on the hot swap-out path for
> compressible folios?
>
> In zswap_compress(), wb_enabled is only checked inside the if (comp_ret)
> fallback when a page fails to compress below PAGE_SIZE.  On the common
> fast path where all pages in the folio compress normally (comp_ret =3D=3D=
 0),
> mem_cgroup_zswap_writeback_enabled() was previously not called at all,
> whereas zswap_store() now walks parent_mem_cgroup(memcg) up to the root
> memcg on every folio store even when wb_enabled is never used.

Thanks for this suggestion; I have incorporated it in v6.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D6
