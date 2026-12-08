Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711705;
	b=qEcxx1grf9aipQ8Co10AyLKUQ41X7UtSHHiIXQB2W1E2VrrfZ8E2wFgzTorMtGKdxRfW
	 pflQc/iSGtacGmXlLKtVbrLzZQQo4epZNoRCgBONdCHzK23AsYJnadEqUkCsX42Bc9BcJ
	 MjO8QM4vUWdrxkOZSG0cwiGDJt6rxwMCLqy2H2ieX5AgfW/r9RhrutocJzWSjuKBEj4Is
	 aMEYm3q04h4u+SnqG5UYhuUOKQ/DLGUZ84hSqBz5TqiYXn1+Lt0ins/NwRIe5ZTv/RrYw
	 RXYMsgP+afEiRyGDhZWvCfNJqHB5hpT2NZ/Q8uN9+sPhuxeCsovnLe8hJMHemEMErcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
	b=Q2WMrGXetygP4KCBira6xKQ3wWoUInrvrrwiuffdxEsb1erw2btiSjIjvmW1W4NH9qtC
	 U67Hg9U9JbJ05JEKjuSFMQ040SK3uHRE3AK3OLI5gDLjBVuTXd2CYb4Oq9tbdLm+T66qP
	 opfybkIBRss4PmCn0ipu5R1GBhrS7ZELppYGL1QVMk52DsiVOKZCIAJ/KmhrnLcwU7H84
	 EjOCWQ34YnzaAbjHzdVZyVct7ptXkykb6rlx7Bj2wWN/gJA9V3MGP80Ko/fliEY0WPJvS
	 apclkiqL1ddZxrVur39WKRsnJgvcBUObQcEIDONKIqi5pzNrLqQbzuPUz7fFF9pRJjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bscd0qwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C377B606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C377B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bscd0qwy
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so788810e87.2
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711703; cv=none;
        d=google.com; s=arc-20260327;
        b=b/mFhiYnp+giRfCfiww8kUafRg+n1mJyjtCNfxCfdGYskfuyGAr/uadodWSTu1fmVz
         XvHR0GYRD9kByfRymyX7y+7eB+Y2Wr7nF4Ou3/yQcQ8Gq8X3AVplLXmF4wmKL+ISawFl
         M1VNaeU1dpq/AtMHjIg2JFjHJ6J4cuKQITggyYsovzOiT7z3YMLf6upq+33r1yDfY2VQ
         C6k6e5aeakuTnbk5wlMSu28iyVl8ZRLXeQXMhDzEb1EA7yJ8cdm796eoyXWvRuCHPZFW
         VwVn+oRWheN5/NIy68uCkC98n4gdJzMs+JucNoQ7ky0ucq/uDpfcBUfZvQGZ5juu58lh
         Mdiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        fh=tu4otoCpPc1XK1WebtYvRJ327gnx//sqPgpuryejUgc=;
        b=k6dc76M9SX5YuuhWMFWulH9rTFu3D5Fv9q8WKsPaKg+Uc4h0dbCtmiURw3Gqczmp3n
         u+/rMmVzyh64NJx8PxooFlWJYjNQIl7P80J8dwrtgY8SzrY8scujXV4gWBVdo1zOmrfe
         5qiSHkOt1B8yy7TwdvnzB2BTZfF7cqSZmXtzj60QadJBdu7lTTfr02lQcc3lqb/QNNnF
         feBHUhtMKT3sa+XbObVb80/WxPD2lsT1XXteiaZSvPUCMYfzLOTWh7pQqWvNZXQpjdFG
         03tmgMbEcb34RQTj85LCN2t3WlA4ISuJGAPJSd040a37D18ibJQR5ZoPDIanbCsIJRbZ
         ySZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711703; x=1797316503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=Bscd0qwyGNYGEd++z23rEA47D0yZr2AQYP+SXeEqjsu9YDpwjJrB2sPUCP91z77EK4
         HgE2Hptl2vE+EE4gSeWRuvH5bdKy+TMLVgOPJvL01uac3DD4nHx15+VK8RwKonBBe2qi
         eTZIlGjLQQVsav5oahc+SMCnRchP2sP3o6qtA1n2feVauJjpZcbNHUw60TjlYswLC7Yw
         3263S/ZaPkLZZcG8zWWnAtvJlDWLBxpdL5sIAYgFtbblm8Bc4+P92U2HLWHlyN/epnlY
         Sc0anM7056CG9yB2XhpbCSKeQO+dS17xRJPokIUGUk552f2BpFkmfa6c7OLyPoPshRVa
         83eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711703; x=1797316503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=fzkAAuX9CaQuTFXPOsCLHQ/P66y25A68bLA1odXfsCtZh0L5LGO+p+hOcWW7msPcyh
         mFht3/TvEJ5HLgT1YlFT9uuOGF5DZcKC35oCAw5KH/ybjHpskiePs5H3u1AfUoCb8am6
         QyGRZeaCuNvZCU3yxiWLdGABhQkwEPKcf+8JIAZTSG3PXyVo2mbQM4/enU56ZOXNCjlK
         9r/yf8FYnrbu94KDqL/R25gGj4jmNOI4EJSaQ4925G2NY5G07lqTZkHr1SQt/1XJQw2z
         jNO1TPyM+ijyaltUEgxL5qk1dhvph8nqsiqGnCTw3VnQNtg1eCrKEyMb/T4JlH6aqsZ7
         zyhA==
X-Forwarded-Encrypted: i=1; AL+hErEsE5rTM2nIQJE9GDHrbmXb70Fr0g0ENdX6HX1Qvz/Ma5B6jq6gZ98kVmkR5PY1I//pi0Yl91gXP0kwOn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsFe7JLTvb2muJPiUi2HGCW1AB6HxOkdHZq20gE7zn+wtTAPkG
	DDx0r8lK1K1CpcvrrALqZVHUito9HnpwCd7qLqEDXGglIVavCjRPoe50PgKlYBbYTVNIxJF/YPA
	r+U6Pf1BDBltm+5q2lYtrkeBPo8T+4oI=
X-Gm-Gg: AZFdTZe8TuAUACAHFG3lsaLuSvgTqaCvbivQ9ppUGxZX3dfTbc3tp5Xf4BiYajDETj7
	Cmwal/oibQ9syBgZWH+HHY83whHwuGCyAM8nFCLnTbaXuRRsX+OF5MLiQ2vgvphTBYpKh0aDh4F
	rN/960eLEPukS6iEJxvx2lqQEKpH85yN5xtCwDGM+tYqjWVj/c0Mj1XCuUAtxjOXj7lRrUpGkBp
	46tvdidgL8EDiBU4MSGgq4pxwYzdMvLH3h7JDSwu+YvgkxCBmp1Bf2wJfFNIejYhF4IhbjkylxI
	2LBO55Drp3hukssu/5N1sekxcflRQN4B2lHP1BmkSNKnuP+r9PVbW+p6aT3XH6nx18LAew7GqRB
	QWuui4mOPEIC+DA0KJva0zMo8FltIseBlYUdaIA==
X-Received: by 2002:a05:6512:32d4:b0:5c3:a0ef:e2a7 with SMTP id
 2adb3069b0e04-5c3a0efe4e3mr1248331e87.21.1796711702801; Mon, 07 Dec 2026
 22:35:02 -0800 (PST)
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
 <20261201053711.8090-9-kanchanapsridhar2026@gmail.com> <axcHGVsHU-iawF6f@google.com>
In-Reply-To: <axcHGVsHU-iawF6f@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:34:50 -0800
X-Gm-Features: Aa3M54oS-yIXLyOdfeaxiuT5ObddpTBJunrdZVMrfi6OqrOlJWEeQ4Osm_Al-ac
Message-ID: <CACpmpod+5phh_L9Xjvh-8Hg4wCvvwDLh=DKMpJb2iEUqOi1W6g@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:22=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:10PM -0800, Kanchana P. Sridhar wrote:
> > The various stages of zswap_store_pages() are broken down into routines
> > that work on a batch of data when a large folio is being processed:
> >
> >  zswap_init_entries()
> >  zswap_tree_stores()
> >
> > The struct zswap_store_context is used to pass constraints and data
> > among these batching components. The resulting code is highly simplifie=
d
> > and maintainable, where each of the batching sub-routines of
> > zswap_store() can be optimized modularly.
> >
> > For instance, the zswap_tree_stores() now does the zswap atomics
> > counter increments, getting pool references, getting objcg references
> > and objcg zswap charging at the batch level. A new
> > obj_cgroup_charge_zswap_many() is added to enable batch charging of
> > compressed bytes for multiple pages/incompressible pages in the batch,
> > in order to accurately update the MEMCG_ZSWAP* counters.
>
> Too much is going on here. I think it makes sense to batch objcg
> charging/referencing, and pool references. Please do those in separate
> patches, ideally with incremental numbers.
>
> For the other refactoring stuff, I don't see the point of having them,
> at least not in this series. I thought zswap_tree_stores() would hold
> the xarray lock once and inserts all entries but it doesn't seem to do
> so.

I had explained in response to Nhat's v4 code review comments why I
decided to do any xarray lock optimizations later.

>
> Can we drop the rest?

I don't think so. The data posted in v4 and v5 clearly demonstrates
the latency gains from a) store batching and b) compress batching. It
would be great if you can take a look at the v6 data I will be posting
shortly and let me know.
