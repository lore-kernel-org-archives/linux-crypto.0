Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797366254;
	b=q27rweaHLiQ2AauTLabBSMiSKAb0QvKWCPFsiQJ98KJVwNL1/Eh8GKKsfcLjuTXcrma4
	 7NF4kzxZ2gCCJBVNC4kzR4HvmZ9kwe0dDtismi4X2X5EqSboYLUGduwC+s5AJR3EacWNS
	 9wPCh+hUci5NWaMLzhxjDF1Q5w9kIuQazSjhRBRdZUppBA5xCbBAGzj+v+Y/etC7vAuFv
	 w0WmufGRWeuEOpKgB/KlRngieo4U0T4W72xqq+B6APEXssMQHKTz072Bg99oTc7ugTp9t
	 owv09S1GrhzpGvcv2X/1O5kqLhT2LEUBhBqnhJbH/EGf/7tXGhMjTJZ362vAa/DspPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
	b=oo7cs2YcowHa65mbyxYR76gn5jqogCpL6ngPEftqOV624nYvDeBgCIGJNS67hbkAbVqv
	 qNvzL0doDxYMC0dxENAMTZD/l54UZcOrMmxiCz5R/j1sfU0IvfZcAriFIt1qcP6GqK6y5
	 NrRw2ERd9xP/I83bC6wzZ3pGlf5UZtIALJiFI1GeCEXi57+ztd6Z6j6kOPg0t6dov0XMV
	 eLGGVgM/cwDZIeI5DEi2y3r/P/8yssej9XujpkD3FLDTW90khHX0dsbqVsB5Z0xDBkfsS
	 ecIPjiGc6+B9lAGB7OblcuF223EMJy0UnJg9yRq6m+n/kZN7cn+UMOJBEqnSYpV/RKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljSZvPx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7565B606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 20:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7565B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljSZvPx
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso869388e87.2
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:24:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366252; cv=none;
        d=google.com; s=arc-20260327;
        b=llb+wH8yCZuCXEkCfYCFVT2UMxJzW33NLneqfLpdCax9GJsWo4m4TZpV8vdPQNMw35
         qDJ24ICidzGmjtIAvt+BWca0jhYQyf7C7uyoCe16UfGRg8RkdLU7/f+wZWTz6bBpIDbq
         NEDIIQ5daKjy8bSceTPTkmUnLIckZUt7TidWALzkgKFf3d+EG3/4WHTqwfj0F0xnmlPE
         DlRZEkPfJRS/PkEX4Kz/UcvJPSVRXc2i4aVWGYEbtvMqLPq4Vx6AtTmENq3Zuf1xRfqm
         ZoeGN48BpqJ16YQjHPwAryWOvpznEf6l3hQOjFa5fgV9PXmtYbLdiTkRNPpl9p9c6x2E
         n73Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        fh=9zu12BjePwK5PXB7ou5vH+vfNpq8IKGlh++OqTEYfTw=;
        b=jDE+ZSWoZ2xx2jsowKnz/oSwvNd7oFrPPrka023auBwKtfWswfaNSZ3cd9GmYIZB1w
         JD9sCn96rqlUx/kr/PJ8/pEvJpZP8ejDurE9havVOYV8kAGXiS7l42qXwa0YH0G2Bks4
         N36RawE0hn9KxDk0YURRmFqe3qi0Uqz9tCP+Ks3Eqg986UtxnxRbSf+O/FBkSU9kPZJM
         Fkfiu3CuAw8FxB3MOLid2znuFZnyL1PGfGuUMaeCxe75cghHzYMznxbA3CsR6uBOsDa8
         SuSkop06e6djQvHACxiPnSjoZfkO6wFR5wP8pDc4VjOQSM+REi549YEqTDd/y1HK+iiQ
         J93Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366252; x=1797971052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=jljSZvPxfTXvQ+WJnC2ueitHMsDRSpn56zZRbxRrFW6a936M/ywkoH8Bco1QaR/F/S
         0Llw5HSUzwvZPyZ1aXyVg3vj6l6FM1ClPdqOhLOJ3KsZJxtgg474rnvN6vbSGPvfg/Cg
         aF1Qlmp6qBF128TEaMKPplcyAhd5uoifQvHeaR+ZeF3qDapPVMVEh2jqzL1OR/Zh7XlR
         9k4R4GcNyWihravirdMB+iStscx2GP3qdkZ1FCnHlZSpyQxahACudgsSX5WJkFPa00Yr
         x4mOavbjfUXqQPD26xDrF6NSPoBUbQM6mDDqAez23T+J9gCHvntKaH+UmeThxVpcgd/0
         rpsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366252; x=1797971052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=uCKqYLOXybyP8uoj6Gz04k/e8n4F8gS5wGeudTymuaqi0J3p2Yah18b5ZN54k+zfft
         RF2sJ1+wfpb9nAbPki3KPI6puCi11OBX2FNHzt4DLjqJPNWD9IR7pAhl5A4tOb1TXfCB
         mSuMLYEC3Rj+wppM7pX3hva5wd+FiaRNmGH7U9TLtSNjfh6zsWb2t+HcHwoRyNBdo5AQ
         OkvIW3FSNCMHBEQn40nI1X3TT/JiVpWCGlxaWQzdgYNM2n+yvkqsRWCizrYrkQISEENQ
         Nna6yfVGolXLKiPh3KJrSK58OeI7PAMRHKq8JCVlRLA5ET41pP0AxuOn2ptC6ZeUDIba
         syjw==
X-Forwarded-Encrypted: i=1; AL+hErGaBv91WSB+TIGOgjwoEDoYzw8PxkBdMVDhEaTIXQBD/fUkkw4JagPoSCxpdKmtwXWALuwiVq5wYJgbg3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQXDZpgTCmaJELtLFGBFHwnOTuMD+Dlb/K+LB7oyyNrbpAHZms
	4AAVXmPPamMVRBXKc5ExY9WhR3uZ+n/1l+tQ1pM2vI2kIYTLB94PKhf7M5U2jg8F1M4e9ZST7eQ
	QorcKfRjTduWmq8Ccnehvme/CBt789pg=
X-Gm-Gg: AZFdTZcYB63v81kzm1e0UaFYDV3msXYhZouWXRaRFLvy5+ayA8UzXbjYRucBcVmLmf2
	GFbUdaXQPwG6nXIealtCtHRJcHU3KhUxu/Dp8cw3CetGycvPViS0VG4vFxq0XM3LPDedVQLWe0l
	FDbCJJZuLyqdIs3Rm9/5xOwR+wcbDk/Iu9xcAVuEXUQ5Ybby6brqD3i2jS6UG8WbqzsnuIqpTgf
	pg+BlgtiaavGoz+j/5LbePXzYIgOdkLzztvcIBBPDLE1CKvV1m1J/pLfwhV9QQjwe4cFhl9EMBa
	RO6gh+iNn3oevlB1sBQ4+jufvFSq9IHegoPcVxyImwR4f+i2Z2txzHq/LykuoOAa+aZXswLm5Tp
	nD3/dypcuqQTFbj3nAH8NdLFK886XNNMId5xZ
X-Received: by 2002:a05:6512:1042:b0:5bf:dc95:3817 with SMTP id
 2adb3069b0e04-5c54c01beb6mr70819e87.15.1797366252109; Tue, 15 Dec 2026
 12:24:12 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
In-Reply-To: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 12:23:59 -0800
X-Gm-Features: Aa3M54ooP-HferUYMg8Hsin9oten7UoLgRXQpgZZmU4UoMkw2wACmghifeGc6NU
Message-ID: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In case it wasn't clear, my NACK still stands, and will remain
> standing until the feedback I have given in previous versions is
> properly addressed. Sending a new version after a NACK without a
> response or any attempt to actually address it is.. a choice.

Hi Yosry,

I have addressed all your comments, and Sashiko's. Please see the
"Changes since v6" section of v7. I have posted incremental data on
patches 3, 4, and 10 to clearly quantify the gains with the Silesia
dataset, where there is no ambiguity wrt zsmalloc page locality
because Silesia is an industry standard compression dataset.

I realize you have objected to zswap_compress() batching that I have
included in the latter half of v7. However, I urge you to take a look
at incremental data on batch compression gains in zswap_store()
latency posted in patch 10 and reconsider.

I hope we can agree that the data should guide your decision on Ack/Nack.

Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
Based on Sashiko's suggestions, some of your other feedback was either
directly addressed, or covered/obviated by the v7 changes.

Benchmarking data:

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
    usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
                Average across 10 iterations
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
                    mm-unstable            p3           p4
p6          p10    Gain
                     12-12-2026
                  v7
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 Workload metrics:
 -----------------
 Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
3,710.4901   3,698.1512   -1.07%
 CoV Sys time              0.85%        0.85%        0.63%
0.69%        0.67%
 Throughput (KB/s)        63,311       63,329       63,260
63,705       63,815   +0.80%
 CoV Throughput            0.99%        0.88%        0.71%
0.86%        0.80%
 zswap_store()        2,285.2471   2,271.4653   2,265.9400
**   2,262.5814   -0.99%
  aggregate latency
  (sec)
 CoV zswap_store()         0.04%        0.04%        0.03%
**        0.03%
  latency

 zswap_store() bpftrace latency distribution - PMD folios:
 ---------------------------------------------------------
 Average (us)         16,006.664   15,925.824   15,850.314
**   15,772.051   -1.47%
 p50 (us)             16,883.760   16,801.496   16,713.317
**   16,638.863   -1.45%
 p95 (us)             20,323.428   20,269.154   20,199.495
**   20,106.987   -1.06%
 p99 (us)             20,689.746   20,591.615   20,543.885
**   20,442.296   -1.20%
 Calls                   922,601      922,600      922,607
**      922,600

 zswap_store() bpftrace latency distribution - 4K folios:
 --------------------------------------------------------
 Average (us)            29.383        29.155       29.203
**       29.345   -0.13%
 p50 (us)                29.310        29.068       29.114
**       29.283   -0.09%
 p95 (us)                31.924        31.695       31.709
**       31.817   -0.34%
 p99 (us)                33.835        33.533       33.509
**       33.642   -0.57%
 Calls              275,147,524   275,130,861  275,170,246
**  275,162,578
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Thanks,
Kanchana
