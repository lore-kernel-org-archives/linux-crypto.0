Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106743;
	b=TpZwF7xSwlrHyzY+b0/ID1s7ntNv2cr2pb+kUfxMlpTIq/Ge8g143mGfC3243O04JuJb
	 rDhANxYKjRgP0UvkXTYRDLGL5D4aWyUWXouTo3dGNo52ESwDUqWPDls2bq1Ej9tmb5fOi
	 BKMTERj0YxJ4cgkNj7wPpAplibjHU+BPSQH/iY/sLRTcjWVV7IV31PgSs+bJ/DM1B/jUA
	 9CZzPers+xwVRByoh55yyPsPydy8Jb1cXECJQMAopGmPqxs8i4UWXDxNQKhASAB/FPgFh
	 OtlP6zhrry2YoYDb/DU5lMcm2BLmE9bQX+kHnDHSlQ6OA+Do7UmYAXG3G4RCBC2vigA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
	b=OcKf9XfY3sCfj9Rjmi9YfwQ5SReo1aigaxqazq+GIBO3ghiIqBgXB4SicFguAYruji3P
	 iC3+w4OdjHLDlUdyjTq6IxJFv+l3B/YtAfhVADfnMDgh8uVic5Ae/dzqVbaDf+B8wlBeI
	 zWGwMP1rAO9Em5pPssIOEXQjsD6FsqTZmrUG8XLQ8yAzZtkZoXLFSXasGmj3tGHoL78Ur
	 7G1Dbv473MKeH1PPuSATRQKMbxjN7cfD1TzX5ajH/MWnH2qfgqTw0k/WOGHEhId7atpxH
	 Ca+Y2SXGoXSc0rVvljICrtWhPLqs/xp0wxFyr4JGnbPXu5vhaL8wToFhB8m2h4hW3Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB9E2u+D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFC8606A320
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 06:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB9E2u+D
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so10933863e87.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 22:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796106742; cv=none;
        d=google.com; s=arc-20260327;
        b=aObCXvSRG58dQG9a7oO6kMHzbwOL0zJOyKJjxvvuXE4WaRii3krD7w2F2vLWzqJRAx
         c4+gvYe314OlTGCRZPHaYQJnQpz9wLpo7niKsfmP0FuoLQ38D4cRaoq1N3YossKvBJiN
         iaP1Vsoi6+Muinjm0SvssHb8K+j39k7T6dkf3XucctbfXt7vEmQ+9sDm/Il316kSej70
         l84AqlfbClibRpt039UNQRcf0s6o9PFEjQXLXS0cQEqt+dfp07nzeZMlide+euEYIjFJ
         8LvdlLKF41b38DAVYK/DrmypumqKLCAD0l1bFoBLQgBAqsRl86dV5EiPZNuiGCJVjzOC
         YSKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        fh=HL++F/z5IOas6zRBNK67T+9tEtEWeuRYD49vH0Xg+BA=;
        b=DJxsHGNwj9cj1WW+XQ7xkT0xkF4T5TzKPW7wOkCcaSNEWYUM6aDTkxrNZHEE8zOPWU
         QdVANd1ydrScA6h2Q94bMrvveZqgPzvGXx6rcBuL/S1G1vQ/HsdPhsXoYIyffc1LoJvq
         pqqnS3qrpsVnZrbHu+CwAWPqOgGK0s1oRQ6NKCU4Mj13fuaqjgx7OLFzS0Op1Uc1yXMA
         +WGy3KmoY0N2lqLdXY3zm+u/vY84XmivRLhJAxb1il/LmJpjEeYeB4MezelqmpcLtQy2
         NY5dQmiSMBvFU9eW3pRIZYChTqYExSGX7cAX2Pu5+jbseBe2YH1o/ZKsbIU8ILNRh4/w
         Vyjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106742; x=1796711542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=JB9E2u+DP/lCW47z/ks0oN6NtP0pzoyBIKm1RRUoVImoTSDc3ow9ASOLo7RpDulWYj
         ZPzx5wZfbs+c00D7X4LKBi0TbxjChiHeCCsSy5JqX/XRHiG4d0cpxUmo3x1Glfe7E6nh
         SedGNZT51i3fCscqq1WXpzZRaP+nYF4e+/WL6oT3bO4+ZyhZQ0TMXI8e/hS0sp6FK8yR
         oZDyTUczBpabaeILLFqKXDaVsVBDHvPTT9bZ9Cr173uVb1+5DPqCPXRAGEBhgI33OHMP
         Y4OxmcXN1PlU33B3T29OdI7yUbkhRYccVDL2/esWu+c5STROyw508lxHPOo9zese5EJO
         0K9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106742; x=1796711542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=JXdJbkBF4t51p4gv/gXSGniL0zJUFE1hmTrew8GF9hQdYsWoVl+m6VfdexhyOTOF9B
         NIQCmxw1qlNfhwtAYZEtEO5hrrKpUPBhfjCX8VVx/8RC9uWL5mOw9dUKKI/DaQ/zVwT9
         QTPHo5F7jirlKAmr8pEF20J99eS0fMfYag3WinNCIjJQTmDjXAY3NzgEySPM29jyfRPY
         xWEvyioz/xiz26y8abl6dTUu+bYsJYaF2Ujv6TwKQzOgNFETR1BIaSEx6Q4Tg4Nd7fz7
         38AfE80NMNghSPII82Qa56+fNpghTz4znFp37Yj8+GKkzB32aTKSETBl/CR6zdjXc/zz
         wjRA==
X-Forwarded-Encrypted: i=1; AL+hErEqkcBs4tSD37d/pKdo9qD0BmX5Oi95nqVllFmsQHH3h9KeXEFwVOGujt74TAozBm4o1VdGZx8qa8QbIug=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ULfd3RhPvCCZY+M2s2bXvr6zGMTz+KATht8qhD0sMCNiSFC61
	Lf+nMHkr1N5I/W2+UoosSwXSCdbLO/IS99YSx6SqauCv2G7w1prIrK4KI7K5EK8VNqKM3yqjJyy
	jQT16pJjmBRkZiSrjOUoXBiZmxSPniLI=
X-Gm-Gg: AZFdTZda1tBhxq/ftnw1haO0Y+bkGGYgankjrmxLB+xl/aDmzawavxyuKDH9xfqjk9Z
	7KofVf1Ndaswo6lryj1oEp9wIA3AAswuuts01Xd6d1VExMJokzMaaFx6W/f+5qZ5kL0PPSwcBk5
	ckgHb9U8U3VSJ7PtkeanF3Jy+XELn/vY5IesLG1VQMgrmIonU3QRWPlaGTxem48DqqZ0XGqIqlr
	QXZPCZacGg5fSjUVnpIW4xfyBcUmxzb2MGMBGhSyAc2lTB7/A1pgOLn1LoboUFq2C8lxqRhZia6
	FgpQU2JBt/nYKJeUHGT3JyhvtntAaYQHJ399i25L5/PQOr/ZwpuO+lE+UPzNQWC4yTcTYFOKyge
	DtPOjNZOLSdnM23o+7Rgiw6+Aso0dwy5iU+T6
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id
 2adb3069b0e04-5c317b76356mr4248833e87.34.1796106741330; Mon, 30 Nov 2026
 22:32:21 -0800 (PST)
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
 <20261120041906.5785-6-kanchanapsridhar2026@gmail.com> <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
In-Reply-To: <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 30 Nov 2026 22:32:09 -0800
X-Gm-Features: Aa3M54rQr-UD_7m2qutLdnRiJuII_LJH-vvUSnHTBlSN56T2L09wy1E9z6_5V7Q
Message-ID: <CACpmpodEWvubD4PtqN+Jn0VDAeMqHM4s1zLWYUN6_Txzxs6uEQ@mail.gmail.com>
Subject: Re: [PATCH v4 5/8] mm: zswap: Store the folio's node id in the zswap_entry.
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 2:46=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 19, 2026 at 8:19=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> LGTM for the most part:
>
> Acked-by: Nhat Pham <nphamcs@gmail.com>

Hi Nhat,

I forgot to carry forward this Ack in the v5 I just posted. My
apologies! I would appreciate it if you can add the Ack for patch 5/9
in v5.

Thanks,
Kanchana

>
> > ---
> > + * nid - NUMA node id of the page for which this is the zswap entry.
>
> Maybe "NUMA node id of the original page of this zswap entry"?
>
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >         swp_entry_t swpentry;
> > -       unsigned int length;
> > -       bool referenced;
> > -       u8 pool_idx;
> > +       struct {
> > +               unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
>
> I could have sworn we agreed to just inline this macro.
>
> (btw how many bits do we still have here? )
