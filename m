Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798371019;
	b=Iy2zcMObOeqTYswurWYHPaacaH8C4S5xGeO3wxcljkAn+NqjGbwTTSIfHUIsvybSCJ1c
	 sX5ytKTq90WEco6ZiOT9J2DKp575yypyM5s+BGnb/zW4m+wCx2JPe38vFrYVIbBhT5jkb
	 wTQHndRSLv7FLa+Wr26DqwA+azoXJ9YwCWef4hziAzgWoKAiDydaT15/PyqF7vi6oiTVI
	 EWFno7OElRlESwlTylfo039/9JHwfz8Tw7c9mBWF2U4GTUNoA732+K/5hZHCdF/B+MAsJ
	 XCgNElBI0BUPQVJKBc+yP7TWc46WT3AjoQgO0XeNxaZ4nU60V14lZEkVFu1gEzAixZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
	b=JnrmBnSQ0lYhErXr1a52zXKWxAYqfwx8IQ8ZGNLZ4a7HgscjG2192zt0TRO9u+5jzumu
	 uFq/DOLCN11AXnVb279neD9bu6TJC7dGZ3sPCeRfxlXQyvjvycKVPjBSBWjB93qRUJ5bl
	 uBUqlBV7j8j+mrXAB1bBfNhpA+jzzQ1WgY0YoXgNZqI8hAwpWsUtvAcYIhsF1TfpcBrG1
	 O/WssW84aPe49qjSfmfLvKauTIhA7c0rqiUVYzN5UwTzDiMIjL9rLnpl5RaB1RE0nmfkf
	 TBsS7JAOCXb8s4xQA6kBMFApgcVFcBFJ+ggh2E7K4CgeECSHHkJBV0UOSF55OGeTAuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axEeIF3D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC00606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axEeIF3D
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7d0db49c8so36640277b3.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798371018; cv=none;
        d=google.com; s=arc-20260327;
        b=MwG6Zk7nl9v6t6NMUkbrqUqCTihBECXjZgTecQfiew6zldaSjCLSq1ZzEDFtQPbYGZ
         IvZtjT/A3aWnQiAZPf3Is7ZWRkzjKpJf2cTWWEV0p6m9mxuFAvJ/qFC6wMwtCUyHpkO7
         Y9zfyeJz3gYxC0zghE/ZZ3f3U5kLvFz16TLzDKzf3Ziu7JFihuoPvcTqWVro1AFQtEjZ
         lxSVqPERCNp1kK089EF6ufPoBiXtzlQSx+rswRr0QQhWAxoD0d4xXSLwxMvDEJjWzzm3
         mgWnXcvQuJp6FypjiHOqpRa+gr3YQdWLeyZ/iu2uJKRXs7H4T7WbhvjfYXPLABOfnDye
         VF2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        fh=7kP0JhLgiIZMVa24G9FXGu4oIvcCyaX4i3QXK5YpXZ4=;
        b=eO+GtNb4KrMIwa8buWON9n4oVyG4anLPGLliqoqXRjoUJ2Ez9biZA5utIyyENbQGHu
         QdnqjaXn0iVXvdyaaY9qD0av9useOXhQPC35FMzZQboXjKDXlpWrhduoGD+GdcEw0p9T
         vVvPDcaUvgcRTSDGHZK0f6m2yocs5vT9vp9Vp73IkqckcyxFmJjPjsoo264Q5XpWnb2D
         HsVTEFDfpuIZa9ETx7oKjXsLdTBjcusWyhYJ9S/LgI4G/02iNfuLADKxoRnm4s2njH8+
         9e5vk4Yn0NjQldl53tQe8zAVaSNEXcCacVpdoX4yEGpkn2GAjp4ZSMo/uRVz/qyjvDRn
         hE+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371018; x=1798975818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=axEeIF3DHkwPBwp2h5WoZRS5y15QB2f8m8Xfh+W5NrqbGgvO6FlczSAxNLCFH23tu/
         UiEg4X6RWBpU6YBdU4YaTFlS6ghifGD/LyjasTb7FOMEyr3l3pk7GuXl2RKN8Pj3wuBa
         nOeejVGZgfzAcWLRetPxStzoOvRBnMp2tY0RbXOEFmtkLGHcZizRPrd1lbwdJeXg+n7V
         MpC2KsUgAJvEtgdqKWOHPYTJYJQAJdbUVKWBoKwWe6oKCW9CO7ooMoMZu7dTg1F9Y1I5
         5+rPdIcXMgZPzx9S+0npWLztYISL+ZjkOdQIONBu0yHeIjLUMeyRzeHr75LYR5PAwQbL
         z5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371018; x=1798975818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=yKSinUnrqIFAiwgvJS+cq2YOv8X++6GYuTj3CWdbNBdr6KHb8fB8UvAoAbyfOiATJd
         FMf5Wog1YGmkW4CZYpm5jHnaMFzJQci3ZZkZC70ucP5bMV0YCs3iIEHq787PFotaVBif
         Sk+p7fM9kMKkCrQSqm5TIFEvb3sweMNt14dPScFzMqfw41sfhBpvlWaCWOkSV+T0ewqk
         fKbS8i9hzBqZwqWuPbEfXIRycUCCGa95wmkK0NdO3FH3QKAE8PMtQnBaqLiXk6JdeHgf
         klnVn7ywyrW9KalC1ZD8i4Z6vfI4cjKwUK2WlEv84dVAOjUZxpIkR8eJF5c80yyzxJHz
         rSRQ==
X-Forwarded-Encrypted: i=1; AL+hErHGlGP7AB/onzbvCiQC3+4dlusNlzFtwNhOiqKGocpZlcPN+aP0B6+7gVAzY61Qf+B8rkqrRPFDAX8pXhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoF98JQwC1RmimzzPtb6etj9xI/waHeq8wVLjupHQRQAZIxzCq
	RtQRBPKP1Cs2hHL3I9lwu9NtjfUYXxFcLhJmBd+9YJg1KDaYy1ZzVatERPzqkYwwwT0j1wQXgdE
	AZ7YLz2jmia9V1WhXBHADJ7kw86Q1bV8=
X-Gm-Gg: AZFdTZeYumaNoojHFk/r7kP/Mv0I/2ACBXKlbSas9+GgN4l5h7fUmOupLEz/DRwoDe/
	KG8iGAwSIyNqP249rmjGPRfJreHxht+prIGeX0oPx80A14HW1f82QwWdpfLNu7DyfmX6ADVIQtI
	co55uMQYuk6S0fH3pTa3Zrtc5V6AUG/OpU1AafCUBbQA6OhFm4fzEaKPUgl35g7wHf8bRQK1w/J
	vnodPz+ehJbgO9K2H5oLSYJ7A/9ZhzSrAAacMg7sGLFyvCRQlgIGMyWotmpRskJwiFSSd/OByd/
	oeOpQOVXpDLwi/VoJhLWiApcYfEFyrORaalPICgoKghLR0t7kwcFyyguvqDH35sIwTmf0l1t/Hn
	YWzfRM51HUz5od7ETckNPKvdnw5t3pol8o792sS7736G1+yXf+IteXEKVeA==
X-Received: by 2002:a05:690c:a1d8:b0:8b7:d7e3:b1ff with SMTP id
 00721157ae682-8b91937f116mr33186037b3.68.1798371018208; Sun, 27 Dec 2026
 03:30:18 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:30:05 -0800
X-Gm-Features: Aa3M54qIR2oAUwtZWxpGELzE7Zk6IqN4WslkGuQtiRX5cMkurNNghqqGohDpLqE
Message-ID: <CACpmpod_hMFFi5inZ+d3XLuGPM2ErwXVXedyiBqUYw0NUOAGPQ@mail.gmail.com>
Subject: Re: [PATCH v9 00/10] Batched zswap_store() framework with compression batching
To: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, kanchanapsridhar2026@gmail.com, 
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 3:22=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> v9: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[...]

Hi Herbert,

I just posted v9 that should address most of Sashiko's comments on the
crypto_acomp patches. Can you please add Reviewed-by/Acked-by, based
on your code review of v9. Thanks!

Hi Nhat, Johannes, Yosry,

I was able to further improve batch compression latency in v9. Can you
please add Reviewed-by/Acked-by, based on your code review of v9.
Thanks!

Best regards,
Kanchana

> Kanchana P. Sridhar (10):
>   mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
>   mm: zswap: Store the folio's node id in the zswap_entry
>   mm: zswap: Store large folios in batches
>   mm: zswap: Batched objcg charging/referencing and pool referencing
>   mm: zswap: Batched entry initialization and xarray stores
>   crypto: acomp - Define a unit_size in struct acomp_req to enable
>     batching mm: zswap: Set the unit size for zswap's compression
>     request to PAGE_SIZE
>   crypto: acomp - Add bit to indicate segmentation support
>   crypto: acomp - Add trivial segmentation wrapper
>   crypto: acomp - Add API to get a compression algorithm's batch-size
>   mm: zswap: Batched zswap_compress() for storing large folios in
>     batches
>
>  crypto/acompress.c                  |  81 ++-
>  include/crypto/acompress.h          |  79 ++-
>  include/crypto/algapi.h             |   5 +
>  include/crypto/internal/acompress.h |  11 +-
>  include/linux/crypto.h              |   5 +-
>  include/linux/memcontrol.h          |  15 +-
>  mm/memcontrol.c                     |  29 +-
>  mm/zswap.c                          | 734 +++++++++++++++++++++-------
>  8 files changed, 772 insertions(+), 187 deletions(-)
>
> --
> 2.39.5
>
