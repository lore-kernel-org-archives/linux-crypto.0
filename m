Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370416;
	b=uzODY+t06EdVXJxfn6dKJD6F+OF3SkF39q5SkEEv5iog2pGfFPVtz+Le97ybiGzqo1rE
	 uFcS7ZHZ8Cl7CybPERMvTbrvsaA5+/Ueg9qs0XnKdjCKbUVUkThyg9OuXBWerBxCevJPq
	 BIns4u7KNtVrtesnIBIg47/SKxrnMbW06t/hs8gmrvKfwRSUxwH0KMVCM4SHeWDzmktJG
	 lzGXFnh+n/s45zlqTJKA+PT73ZBYQEJXr284MJO6DsPlakJSdX0oknL58ZvTUgWPVpYpC
	 1WBaccd3kAzAlpj7aHSIYJm2Fa0HHTi46Lw/sEMb46PreyKf/5f0iscQy1N0qUS2n4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
	b=eEYEzmX4UVYCoG6g1muU5symMkytRwK3Pv3hd4KM++WRyETiOA4NBeNKsgs+ldSitv+d
	 rZ+JY66JFZOsDi5cIxhaWZ4TEtjevLO0j5wGjC8Ej7jfe1U04e5DaoD0n6/9gxE5uEg2H
	 Z9/VH6LHkZ8Y4dy4Rw8n/RkPrmwav/MdYJmMJD4c7wbrgk4xDQPqDtV3i4H7c3zTB2QgH
	 suwfHQlSwzKRMNEFOHu/gJQMmrm9Ljmf3bH99ZQSyq37k3rlDxJe0ua3XCJZevgYm9rSh
	 +QMSz6ZEMcOJWvTCTB7qgZltV+fYoKSe71/bsMvmhtj5M12huw6EzPparsxEdF9HEiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmnyqb+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB1F606A324
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB1F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmnyqb+5
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so16774271fa.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:20:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370414; cv=none;
        d=google.com; s=arc-20260327;
        b=DxBY5HlgJx51bFhFcD956tRoHruewxuM7sfjXEPVAg9CeT+e/kt+I6RS6ZRf23V8jL
         1hpHLtmSby2EAgxsTPRSnX9iov9neOjK0aoznIGMlG52GGhcuNrZ51RnYYyisenWbidb
         c6kUkOEsVG9ZIZCk7VzEoDK2+kZPw7jkRNjXfBMwiLLSp5ax5wLnUsjpUcATczQR9RqN
         7HLmWwK6rOzMVaj6pM9+C49vgS34vuwbJ4JObroZQ1p7gXjZ9q30Rfy/gdMD0Z0vJ1o8
         KtCjQX4G/iVz5wOzOY6dYW8qlpWm+eAnG0rMynch8Zr8xEgTqqKSQEotoUMAGmrV6X+u
         rxUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        fh=VLA4PDGZQhBCRaBUvXzB3l0Ic0GbISKrXgIYjVewhmA=;
        b=NUlzg6urWbjIUdVGoewVRMMadDasi/9Sc8mSc63woClYOTNMJynZKREWTq83FVoFzq
         MPZTfYxVKr36xkONxZVftg5HcfdEHPuvKAgBk/XttRJ/Ifkjani3lHwUFH3VrcJE259b
         6rT4uae1XozSzNouHAAkZexcQSv9G1fs+L+aXfsf8x2ETDCIqZIPDau4NHPagnTFzDjO
         kuSSUQ0AuVthIQeVJB/ZOoSY4YlNS8QrhLjRM6CBwfcP4GXlFX/lI4qy5EADjAOeXsrR
         BCiIg8W4RaCE5Z1SAE8P9PmyDn+MnLUOF+smooa60psNl8S1QrI72uK5CyfjY8xmNizU
         6aBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370414; x=1798975214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=kmnyqb+5UynT9ovX7xNN07XrvDSMmdSIt0wbUOKQ1ZKWN8D5m0K/dr7WRQFY4M/4Yg
         rp8Q3CDbGC2tqHlvNBJfpxrxLkLKp0j3v4gKXQeIYI4qmWeyqiCg/OndZoHsBIp5rLnJ
         HSv7VgUcbXF7ZHOOGHUfGvO5nNe4O3PJVmfwbF1B5a0ODCv9knZ+akQC1Mw+F9NTT3Lr
         vDvDLRgju0IJFJa+EDoi4Io+5r29ZuaNya5IJQQ3CcbefYIgcMwwX5R5q7us6CmSUlik
         op3JMuCl+mI/MsPu98hSa7Non3qM/bpOYD48magU6B0N2tj7qUThgLJDUJdAB3nvck6e
         vvoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370414; x=1798975214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=Gh6ftvFfgG87M3qwz1iPd6/1Oocdid0pVGt3rrI45y/7HYBGqNNKOflTTwldyR3hvG
         AQOQ4KB0LeG4MIe/iDIaIuWtOX+a8yDVdpFLluR0oNJnV25LCmBVZhTeeP2gI5/uxnxW
         FqyZvoyPhHUZIKbYHe/GjbC38NAm1nbCw7QqVzYn5abejFNQfa/K3+QnKjQ6HN+ihmvm
         a1YXq/MyVm5FgfHr5bVdANHlcjkIuUSrhsIGM0LLTkrezkdkJewE6XTX4szRqw+K0Nbq
         cghw47D/ebwl0QWWu0h8OOq3K43KLCEkm7SB5VIe8h3TE7MV1NCeHeKL/1myvC8F5LMt
         Mu3A==
X-Forwarded-Encrypted: i=1; AL+hErHRwKSl87U/Oi2tyA7FrtSIIfH++hO92ARsuFqkF7tNlCFONbtS30M56Rcl4GP7j+7Gc3pFJfgFfcWE/+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeTfx6Lspf4d6ksy1uNWtcZAfOmcJW7NoN1W84r39E0lmTDNYw
	gkGpXe/WbaPEnf+/umpkmEf/20XRgQQt0Ay7gwyn4i9aVUgjfgonofoyljpCYa5NiN5Hq3G8mRI
	gK0DAQWrf5izv0bkXXRsSH0eLlUFgmjo=
X-Gm-Gg: AZFdTZdRE5vino/ILX6j1xHWacwNA9SVdRyAzEA3oI99d3uT7AjCAMI9dFm8ZHHtunV
	5ErNhUpXQTroZC3ClEMC1+udcStMfZAS1X/ysIpd6924bNeYSeb/i+qaBFFTUJ1SujfmeOkCv3/
	qs7KIlQLy/J/g3YbYb+BJrDuLstlqzSI/dCEPZZtgwb7cEtH1ESfnKC6qkoPgtUqfOvo19RfKJZ
	j3tq0bY66UA9wMiYpl8bv6Ud7ZtZKWJ1sllIQ5Rc21u/wFzRo0lAAX3wnfrkA4dEw06B18C4HPv
	zN9z1LQmJeqlCE+LsO7hzXblHlogX1F4B6p6Pi+FwDuLAcaFVNbLxwK5DIKVItzltNBXRwAwVlf
	cUkviEUXtC7Wq5llWx7ySmoF+JM7ndkweZQ844qtoCwGSkrJ+Ojk85NE3TXLMw/Ie11F6t6s8Q/
	Sgwn8=
X-Received: by 2002:a05:6512:10ca:b0:5c5:8575:6e45 with SMTP id
 2adb3069b0e04-5c5a3cfed20mr3618378e87.33.1798370413831; Sun, 27 Dec 2026
 03:20:13 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283876@kernel.org>
In-Reply-To: <sashiko-outbox-283876@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:01 -0800
X-Gm-Features: Aa3M54pE67CKlbsOLuxFp4ZU1r-lb2rliokqJHU7szUrdH7SVgxn_Z_foH7eNSg
Message-ID: <CACpmpoeq=sSPxGYeig11cxRkYwXKh2ZAdmdw8F4LLgBcvQk4wQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: memcg: obj_cgroup_charge_zswap_many() splits batch into
>   two page charges
> --
>
> commit 3fc2617b940ffc283bc5ad70bf59401fb6ec9be0
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit batches pool referencing, objcg referencing, zswap atomic
> counters, and objcg zswap charging in zswap_store_pages() by introducing
> obj_cgroup_charge_zswap_many().
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..13bbbaf5b75f9 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
>
> [ ... ]
>
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >       VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -     /* PF_MEMALLOC context, charging must succeed */
> > -     if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +     /*
> > +      * PF_MEMALLOC context, charging must succeed. Charge whole pages
> > +      * directly and pass only the sub-page remainder to obj_cgroup_ch=
arge()
> > +      * to preserve the per-CPU obj_stock byte cache (which is u16-bou=
nded
> > +      * on 64KiB base-page kernels).
> > +      */
> > +     nr_whole_pages =3D size >> PAGE_SHIFT;
> > +     rem =3D size & (PAGE_SIZE - 1);
> > +     if (nr_whole_pages &&
> > +         obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +             VM_WARN_ON_ONCE(1);
> > +     if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >               VM_WARN_ON_ONCE(1);
>
> [Severity: Medium]
> Does splitting the batch into separate obj_cgroup_charge_pages() and
> obj_cgroup_charge() calls defeat the charging batching here?
>
> When nr_whole_pages >=3D 1 and rem > 0, obj_cgroup_charge() misses
> consume_obj_stock() with probability rem / PAGE_SIZE and issues a second
> obj_cgroup_charge_pages() call.  Under PF_MEMALLOC reclaim,
> try_charge_memcg() skips restocking memcg_stock.
>
> For 4-page batches in the 2:1 to 4:1 compression range
> (nr_whole_pages =3D=3D 1), that averages 1 + rem / PAGE_SIZE hierarchical
> page_counter_charge() calls per batch, matching the unbatched baseline
> and leaving atomic contention on memcg->memory.usage unchanged.
>
> In addition, on 4KiB base-page kernels, incompressible order-0 pages
> (size =3D=3D PAGE_SIZE, rem =3D=3D 0) now bypass consume_obj_stock() comp=
letely
> instead of consuming cached bytes on-CPU when obj_stock holds at least
> PAGE_SIZE bytes.
>
> Checking consume_obj_stock(objcg, rem) first and, on a miss, charging
> nr_whole_pages + 1 pages in one obj_cgroup_charge_pages() call followed b=
y
> refill_obj_stock(objcg, PAGE_SIZE - rem, false) would cap each batch to a=
t
> most one page charge while keeping obj_stock within u16 on 64KiB kernels.
>

Good catch - thank you for the detailed analysis!

You're right on both counts: splitting the batch into separate
obj_cgroup_charge_pages() and obj_cgroup_charge() calls could still
trigger two hierarchical page_counter_charge() calls when rem misses
obj_stock, and it caused order-0 incompressible pages (size =3D=3D PAGE_SIZ=
E)
to bypass consume_obj_stock() on 4KiB kernels.

In the next version, I'll drop the split in obj_cgroup_charge_zswap_many()
and call obj_cgroup_charge(objcg, GFP_KERNEL, size) directly, while
guarding the consume_obj_stock() fast path inside obj_cgroup_charge()
against the stock->nr_bytes[] bound (OBJ_STOCK_MAX_BYTES: U16_MAX for
PAGE_SHIFT <=3D 16, UINT_MAX otherwise), which is more along the lines
of what Yosry suggested (I think):

  - On 4KiB kernels, batches up to U16_MAX (including order-0
    incompressible pages and typical multi-page batches) hit
    consume_obj_stock() first, and on a miss __obj_cgroup_charge()
    issues a single PAGE_ALIGN(size) page charge and refills the
    sub-page remainder into obj_stock.
  - When size > OBJ_STOCK_MAX_BYTES (e.g. multi-page batches on 64KiB
    kernels), obj_cgroup_charge() skips the guaranteed-miss stock
    lookup, issues a single obj_cgroup_charge_pages() call via
    __obj_cgroup_charge(), and refills remainder <=3D PAGE_SIZE - 1
    (within u16) into obj_stock.

This caps every batch to at most one obj_cgroup_charge_pages() call
while keeping obj_cgroup_charge() simple for generic callers (avoiding a
rem-consumption rollback path on -ENOMEM) and keeping the handling
centralized in obj_cgroup_charge() as also suggested.


> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D4
