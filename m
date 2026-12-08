Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711826;
	b=cCF6sx4RORtz6/8pYOeT+HOif2CTtMgV2YJZMv3LygcvmhZNAmbrE/ILdBVCJveNitON
	 TeEv3eA5OY2vhwK7FXumXg7zmh4ogkMQqH1lnQY/A1z78akA450Z3CSj9IVk9tbZbxeUm
	 nVprZeNNfWiWHN7xRhGnNpKCJzQ7p0Zlj+PR4n2/T+PXLU94Fx0QwtOxr/2JYAhAXjzBp
	 NV8VZH2IXm27x2XpHjwGEW5RqU/7oaTReTDP/XoEisqMIaDeikjGxl6/MV8qCJxcsQ0wV
	 am/ZtzxXuhoWCw2Mep0sxbeHkBiI6kRx0vT/aN+y2g5SAqDuQ3zoSx97YJjW5VUuhTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
	b=5Mv6Uo0WaXv5gjSpqAcM84qmGAn0kHMqRx2R8Tx46Vy5lUN5ey+5swXCA1x1yPb8iBAr
	 5dnov1KuFoi79tocd9redbYtENr4QFl76pSu39tvsff21ClqSZrYpi57+zjnWC9ghidds
	 0QRbL1pmbaruVOW8yGy05GKFal8QBnUDv7zNQrp5fDKQLkYs8qSlyFrvKNqHUdmyD0Gc6
	 D3nG6qYat9duDgA4XauCLWae0vF71gu5tQjLOmP+dd6UtyRIn3PA+r7AvCNb3+uUmzeFn
	 tYndmKt8Bf5aHNpiqpRXm0dcIoBNG3/Po1yYtLtJ6P5aY+RoYp0ZAv3pAH2mAHomlbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gny2bS7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640ED606A330
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gny2bS7q
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b035644debso5782051fa.3
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711824; cv=none;
        d=google.com; s=arc-20260327;
        b=DIU/i9/zEp4m9ZJVps3cbkRGS78wpIK5Cph/hUkUxdWzMLgqHQaZKew/iHfYzEp9kj
         AdHliJN4xDqb8rNY0yNe5FdNM77+m+Cgratslw8C+WAL/7Tk/S6lwctTgxiJui6YCJco
         OnwfPQdBcFDTkAEyLtPH7hboQwIEVSt8492SbH8DhK5h1Igq/VhAo6tbTmP1ioETnpPN
         ZiifW0cogmWWYhuONQLV0jBK4Tg7DUr/jsqpDD4j02DSa+uKfCI/Ol4S4oIQUw0Vb5sO
         QS2UwQptG+5NX0+Jy8+ogo1xtd1r/nQc5804a40s4/OLhyPV1QQYEzRHkg6D5O73U2ga
         xJsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        fh=BWSyisTXWo/ugZedYHY42BzHVv4krkQyyxqUlRUbMxk=;
        b=UpDngB/C/tDRYxId32uMlSUy/assasKsa+t58FFM/k46ABdDrAADlxFfK41h34KC2Z
         BGtfwOtCmd7/Q1sy+tx1E9+7wFSus+myTplp2Pc4iwMl/T20DdArxomTHvDzcjZmJhJ/
         zOun8y5URVnaTp0H0eV9LkK/Nh/tUiiJKLjcEh1roIqEQ3QNlpkGay/oDCGJr0Fm4Xoa
         SU3VvNUjLBrpyMfjW9epVa4nJugBUtMjxMV8s0G7kHwwThht12I5ax6dW0QYrfAwOBv/
         7GflKzj3ckWMwzL26R3gQvnDjHktDPChU2X5HgHwm31lQ9D4jEmrAhxRMtVN3boy4UJ2
         0+Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711824; x=1797316624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=Gny2bS7qjV4tpBCU/+YXxIgmK94P714hrNfMPavbhynXfzdfMn3z1LKWpIZvlQ9QLM
         PEvdqpIAefx58pLrmlFfxfXUfURtLi4cXzcMUJgMm9pjwOW8WPtKYhLAFH4qmd3szV8m
         qVk3joxzL7qseAQsvDhk9/vGUv6BhohtBKP6D4n+PfaalAc/daBAqOWSzOaStEu+kraF
         QW2DiFp2Onz4plbOAvVKOq2ukBxU9vqn6pWMaMejz1sCo5vEZIIsztHF6PBuEwlcl9MH
         Agc5YcVN5cHY7wZBJ7LjoQ4CybVFX1xltVMIwhrRH9tD5y97jcSl6O9/b2hZAqraSa3f
         O2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711824; x=1797316624;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3+flec3bj7s3I9jlpDXWXOzqshLEga/Q3USbJonnCQI=;
        b=rzoCa0B/g5vQUKbGe36PDqJET+2J1CcDGyi3pRirGfMocSa0l+P7adrphLQw1NgCGe
         Fz7fpc9d59kxHa7Hz1JOTX4PF6+vHEogNsHl65NYM87Vvs8X0LDQHMlrE4j9pJwT8luX
         67wJbkZxB5CzVaudx1vxZ7TBgMlofxzuNB+SeOVBxw8WeoAEZ4Si6nncVYI++G8z1hxP
         Pa0G6y94E4u6JskMenm9NYXXxHPZWYMlFhELZErpIXKB7D5CzSpfwFvqwAsjHyifwlbV
         DOOMSAjtuYa+BRZiWGNH+7VNRUzrDw7oEVwy8CHoc2ja3oYz5OIz/PvFaXAqY3h03aTp
         wYEA==
X-Forwarded-Encrypted: i=1; AL+hErF3bIKnhDr9aMmgLjFmiNON/JOCDbHV6l2kTD8kWj8My6R4R72Q8Q4bExRxl8E2RCWAYzshwX4PUEIC6eI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCOF3mTcUNDE1i81ik1IT6WLCrMMe7ehGzC+iMadzrzLRUkQPH
	zccFndN9nlv+TMmwYF0IBJ10DDf/aAJBVBtLUIJJFaVY71iVU72FtCZH2p10YG/+eUtK2S7nt5O
	S+fJtqtSFRpynCGe425Gj/ODP95ks2bg=
X-Gm-Gg: AZFdTZdoyKP+3bUEicWcX7IEhPTpHTdyU4w04z4+lytKEyZ4SX9t/1k8Qo69ntHaRqs
	UV7NGgcgBRWowoO0vFXuKCIRFPbkajDsFt21io3fFXjP2B9xvyI1dQ976lVMqIavwMyLaCUpcOe
	JjcwIDcOPaa0iQR7lk3UZGvo12EwUjgCnDQbaNBloDU/HGe5PLtyTGC/5d3FzaJL3L2QymcmJ3g
	FygULZYoZb4kmMMD8ldBY1MgXAVbiemzL3X3PnmHgiUWTfWlPVx2+AGVFy6aZB3Ytb7vk5rAr05
	sUQqt2YV1st1QOPQoBNLZ4LwRaQt9wTy9mIvHWJOL6+HPS1sM3WPZduvFHCgGd+WibPAwoSja1O
	zBi2MrhH9zF2ryUz0dWuFFH1u/mDXj4ujVC4hIA==
X-Received: by 2002:a2e:b8d3:0:b0:3ac:e4cd:d824 with SMTP id
 38308e7fff4ca-3b0044d34c8mr29123841fa.25.1796711824439; Mon, 07 Dec 2026
 22:37:04 -0800 (PST)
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
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <axcHf9CgdfA2oxu1@google.com>
In-Reply-To: <axcHf9CgdfA2oxu1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:36:52 -0800
X-Gm-Features: Aa3M54q4j5W_rL5qkU-rTmPOHB6GixM4aX9Pn1LIThsLbtpztE_vHLAENse4Kro
Message-ID: <CACpmpodQWVfzOLYVOH_MwP0EAG_sn_Ns47J4afm-U0GqmYqCfA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:11PM -0800, Kanchana P. Sridhar wrote:
> > A new batching implementation of zswap_compress() is provided for
> > compressors that do and do not support batching. This eliminates code
> > duplication and facilitates code maintainability with the introduction
> > of compress batching.
> >
> > The vectorized implementation of calling the earlier zswap_compress()
> > sequentially, one page at a time in zswap_store_pages(), is replaced
> > with this new version of zswap_compress() that accepts multiple pages t=
o
> > compress as a batch.
> >
> > When the crypto_acomp is used to set up the per-CPU acomp_ctx
> > during CPU onlining, the compressor's batch_size is obtained by calling=
:
> >
> >   crypto_acomp_batch_size(acomp_ctx->acomp)
> >
> > This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
> > overhead and to reflect the store batch constraint of max # of pages in
> > a batch. The clamped batch_size is stored in the per-CPU
> > acomp_ctx->comp.compr_batch_size.
> >
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
> >
> > Regardless of compression batching, we always process large folios in
> > batches of ZSWAP_MAX_BATCH_SIZE.
> >
> > If the compressor does not support batching, each page in the batch is
> > compressed sequentially. For batching compressors, up to
> > acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
> > call to crypto_acomp_compress(). The first phase of zswap_compress()
> > thus only calls crypto_acomp_compress() until all pages in the batch
> > have been compressed. When this finishes, the compressed buffers and
> > compressed lengths for the batch are available in the
> > acomp_ctx->comp.sg_table->sgl scatterlists.
> >
> > A new zswap_update_entries() then iterates through the (up to)
> > ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sg_table->sgl,
> > allocates zsmalloc memory and copies all compressed buffers to
> > the compressed pool. All existing functionality on zswap
> > writeback_enabled (or not) fallbacks under various error conditions
> > denoted by the crypto_acomp_compress() return value [compression error
> > is also stored in the individual acomp_ctx->comp.sg_table->sgl
> > sg->lengths in the crypto_acomp_compress() fast path], is essentially
> > preserved.
> >
> > A significant zswap architectural change is that the batched
> > zswap_compress() incorporates Herbert's suggestion for SG lists to
> > represent the batch's inputs/outputs to interface with the crypto API
> > [1].
> >
> > The introduction of zswap_update_entries() presents an opportunity to
> > optimize the task of storing a batch of compressed buffers. Subsequent
> > RFC patch series will be submitted to optimize this phase by replacing
> > zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
> > latencies.
> >
> > The batching framework introduced in this series improves zswap_store()
> > latency by a lot.
> >
> > Validation was done with mm-unstable as of 11-17-2026 and with this
> > patch series.
>
> I said it before, and will say it again. Please drop this patch. I don't
> think the complexity for this is justifiable. The improvement it adds on
> top of the store batching is not worth it in my opinion.

I don't believe this is a good idea, since data I published in v4 and
v5, and based on the data I will be posting with v6, we do see
significant latency improvements with zswap compress batching, and not
just with store batching. My cover letter in v5/v6 also includes an
analysis of why we see the latency gains.

>
> You're holding the rest of the series hostage by insisting on combining
> them.
