Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709751;
	b=ZzFScHPkPnS5JfXj4JSRC2MVERPpJtV0lKwLcesz8NQ4KHkaqxGffqIJcMGPwlHcKbvO
	 kxjwQkJsUZkIlbYd25L93qfAYBDrYvzRu+idhPpXzs/0Sea7XuyRTM+R4Hisw4i3Mxjz1
	 N9ijXsYI8Hkg+bYeAM2laUoDe5hoKae+Ht4JpIkpAndCMAW+cE09JfbYtUprXKz8QfS58
	 EzKVBc78svXVtE8nohT7dFhHEGCFJbFZsGOfKDljCH2k7hXB+kvo5BVvfgKNg9K9tc3ms
	 I8GM3xN+zu8w62jucl2iJHquBEuHzup04BId5tqeECCBbm1Xw1eUJPIsFyrzfyTxSbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
	b=TI3Ii/DMx4oZqkoiYaUqKYrSAphQN/LscW0SGD2eHMypmMEMK1UztDPk7iWvHf4LIQEw
	 mWqsC8UJjbKLNY//YPIWn5RxLlJlC5tFAlEabYYtNdvUlAjsQu7J/0d0rEOMWJR78obpR
	 ejx0VAs4PUPp52azkDZK/OmUYlhBepWc0WO4aOoNZ0mOaWIeYfQpPemwCxZzB8DovfZjc
	 bQSFikq4RYcAFaUFfB73/Q1cr1l43XyUHRvpcr7qv77XjmVMG64dq377gZzoOIU142bLg
	 R0D31Q8HC9fqr97SGW40SA3brKkkfArF4kmFDrsd9cPE/flNf7nB4YH7z5rBiy89htA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7ZYTS6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881C5606A334
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881C5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7ZYTS6k
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso402213e87.2
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709750; cv=none;
        d=google.com; s=arc-20260327;
        b=U3LptlDMglMYTvnDFpYO2bcmSh9GrDWkoz2sa6HqJQexDEqDWMmE0JHHM+SZJ7rxRH
         wa2zSeR6e+bauTM+j6lr+MA+/+FYTqQI8fdOqZTveG2JeGJgLSNsy12F8PEH1w5iyc1H
         twB7r3q1r/MM73JyyzXgIMcUBE+SA1sqDerxmn573pX+PE9qXve9P/v0xghKTgdWK52u
         V+ae16zs6k/t4NlGxul28O5CLklB3MtyfOYW/NIe0imgL9fjqx8s7Oo7lKFx3ABkseKL
         G0/v0nGd+qWWJflBoaS6wwILl4eO8txF1E2gp3RsBYg+NYo5XB5B0XZnP+Iino958X8P
         iOnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        fh=V/vq4+sUcGjzJmVl5HZGY4ikfE0Q5izMkpXI7+zEsWw=;
        b=Ij0YRnhilxxKb4VEQjaxhU7taZcgzgqfk8stcXxvZzt6m7nkKSk/J2kus11xaO/yA4
         6atosU7cYDNj2zVUPf2jKGXYOQH3SHa98JTqGro4yrTRAiQhc6jp7aRFPcfUowzbm0hy
         NpmRRS32Y7lBCm94kPxlGjjv5w3iIrfd+w6pqDf4+Y1PgC2uuZFlkuU6NWkmTaZjgdl8
         A5wyq2HWmN7/qA97QvT27Ejj6hb2sc6dgzpyTdPmO1gdrwUiFdjLIXVajiAvfRVfCj/m
         kNftCwEtaSGTdZPbw1WCxA6zANNzDNzA5AEdsDLaClSGFp7JSRz+uuj6vMUgAhQvS4WK
         jX/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709750; x=1797314550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=Z7ZYTS6ka6AxBIy367BDLz0K5+GfxJ4/6onKXMssVKTbZ7Rl8PmTYFl4nn+M5vuPuj
         TjBChnssD7MFZctJgubwP36OcJh3zv5MV8Ux6i7Zwkp9F9jrQHpGPVSqVje6QP3hk3wf
         soiPgvm9ORhRjGylrehFc+vKb/kZkdvsT+8xcJXjIBnDMDiCjkMioRhRXw2MDdhFTPVG
         +FYEo2wuBdk5ECjh6URiew5NrRVZC6GqkLsKXiLSgrYfJ2h+keOqt1E7UEaobuDPAl2x
         vtTA5EFzkteeS9JDPWG/omJw7bnY9K6XHo1+hHQqWefGD4ooIycNfrMz4av1ipTY3wiv
         OBmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709750; x=1797314550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g28TxJAh5rerhFvk0qIKMihNJ2UuMJ2XLSplpGJzpp8=;
        b=HbTarQAxwDUbybHzYrtDyqFN1DNql8PzuCNjLG2kIXagyANkLH+q4txu/sFRwpqDmP
         AqxEzqr0BSy0BPNOcfjfXPFpCWSrWeBnCuvDgN2tQN5dYUU/Sq7fdjJOqGlojKiQiOja
         KXFqrhrJqJS8GMcRt60V2uqT9GUAdvI2up8BRF9vyPZQMet7AoiWNJ1ycIY+CnAEPQlh
         jCYXaXVwo8lV2TIXIQyuopU0haBVLaBTlFHNWqM0L2fBoD6rRvvEpUan0ahEiB9LZSMU
         hxXYh/zj/Mno7FQ83w2ukdfbP5nkLkmIJKrfmhhchuB+GyklgcEVV2Dcyg/XeaHfkI+L
         ecjA==
X-Forwarded-Encrypted: i=1; AL+hErFhxo3fonBy4OO54nqWddIR10HONMmJlyPnuNXj6Ceq6dbCseZkI8MfOgziQZmzp9MEy/7gsmmafthBbrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEee5ZIH+hBhbDgAFkV8Rj4kOeRv0iXvp5G5L05Jr3b56jfxhDZ
	KcVo2hlCSzQmE9BOuM9LDngB0WaeXNS7fBar34K1RBGGBy6XvaLds3A8v7UoWiBfAOEypLq0ikT
	eFRx8u2wx2FJcar80DoVSRpM9NoKlO13aDpgg
X-Gm-Gg: AZFdTZfDE5nJGgdU7mYcTRl2Mft3ouZgJt7xk+CKQXExqAsxOFlVT0Yft5zSI+Po75m
	s04zsAvYo2iEs46Bevhts2l3Ebi9u82pj7TBJGUVN8GxphEEMjUnCh5k7FoSXOTjry75bPvTME0
	hdUiiBIeQqVHLYNvOuXzaUbV4IMM64CmZBpEQ0IAZuV1NhV83zCCDorbv1O8YWdWy3WrK3JYF7x
	OT/ui68sfBQS75jr3/3bC5h1TLTWag1GAMYZj0iENZ+JBMB9UDfpelfp4Vcxlz9l1FW7zoRt+T3
	rFdRZa46RxqN2EEgLUUYqZLDgA7+Hiq8D5aIVNmrN75PHGVSuLhwy+HCsTPz4PbNIqnMIjmQFK/
	jAs7J/DyftpW/XVPIf5xNNQkn7YzXlcyLEu9Q
X-Received: by 2002:a05:6512:33d3:b0:5c3:9d88:4741 with SMTP id
 2adb3069b0e04-5c39d88481cmr1475294e87.54.1796709749518; Mon, 07 Dec 2026
 22:02:29 -0800 (PST)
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
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244915@kernel.org>
In-Reply-To: <sashiko-outbox-244915@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:16 -0800
X-Gm-Features: Aa3M54prt--IRI1tJFbsOPW3Iy5kJOmQERWoG3fr98BxEoC7QvlZS2ISnLdNX_g
Message-ID: <CACpmpocUQNdPt4UpFBVLEG0PEAOxQ-stUpg34qRfnvZBXKTz6g@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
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
> - [Low] mm: zswap: signedness mismatch in min() in zswap_store() on
>   32-bit
> --
>
> commit 33d59deafe5bd8836dd31d0cfe74c0ce9f35c05c
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Store large folios in batches.
>
> This commit replaces single-page stores in zswap with batched stores of u=
p
> to ZSWAP_MAX_BATCH_SIZE pages, allocating per-CPU destination buffers and
> slab entries in batches.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index c0c00696599b1..acfb29f3404b8 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> >
> >  #define ZSWAP_PARAM_UNSET ""
> >
> > +/* Limit the batch size to limit per-CPU memory usage for dst buffers.=
 */
> > +#define ZSWAP_MAX_BATCH_SIZE 4U
> > +
> >  static int zswap_setup(void);
>
> [ ... ]
>
> > @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
> >       swp_entry_t swp =3D folio->swap;
> >       struct obj_cgroup *objcg =3D NULL;
> >       struct mem_cgroup *memcg =3D NULL;
> > -     struct zswap_pool *pool;
> > +     int nid =3D folio_nid(folio);
> >       bool ret =3D false;
> > -     bool wb_enabled;
> > -     long index;
> > +     struct zswap_pool *pool;
> > +     long start, end;
> > +     struct zswap_store_context zc =3D {
> > +             .folio =3D folio,
> > +             .nid =3D nid,
> > +     };
>
> [ ... ]
>
> > @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
> >       }
> >
> >       rcu_read_lock();
> > -     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(=
folio));
> >       rcu_read_unlock();
> >
> > -     for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> > +     /*
> > +      * For batching and non-batching compressors, store the folio in
> > +      * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> > +      * are compressed in batches of the compressor's batch_size. This=
 gives
> > +      * better performance than invoking zswap_store_pages() per-page,
> > +      * due to cache locality of working set structures.
> > +      */
> > +     for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SI=
ZE) {
> > +             end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
>
> [Severity: Low]
> Can min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages) fail to build on 32-bit
> architectures?
>
> Because ZSWAP_MAX_BATCH_SIZE is unsigned int (4U) while start and nr_page=
s
> are signed long, start + ZSWAP_MAX_BATCH_SIZE promotes to unsigned long o=
n
> 32-bit builds, mixing unsigned long and signed long in min() and triggeri=
ng
> its signedness BUILD_BUG_ON_MSG when the compiler does not fold nr_pages =
>=3D 0.
> Dropping the U suffix on ZSWAP_MAX_BATCH_SIZE (or using unsigned types fo=
r
> start, end, and nr_pages) avoids the mismatch.

Addressed in v6 by using unsigned types for start, end and nr_pages. Thanks=
!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D7
