Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796135905;
	b=CLOuvaWSL2HTM0YGRyN/xPtkq/b0weWSHRZ2esn0bTij8Ng1TB6rOm3P4zl05sKuHBA+
	 3ACBb7QdWHxOF723zDdX+regGSXl2+cT0T25AOuknCuOFvngyIiib2gTSdUDBRyJTQdl3
	 /+iQvqcFlRaNfhjPWt76QQSO476vcq0fFjU6nSdTXTEwEzxmP0EtyOizAjFylSD7AkZOw
	 e55G51kyfHhq77LquWLhBHeCa8W2zXS+e3LAmPjboGgY6QyT2sgB/Iaj5t5GDw0Bv/Fu6
	 WI7HA09LpAvaixLym/NNHQn3fhFL1Oqjtc22hrdxQqlOQIYxiKyL7kKNzHkkqcEetzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OU/z0Hq9zAOykDmWKxbyt3pCwP/8KjzZLq/Qs52Lfk0=;
	b=mrCsPF45UNTDlnpsNkMFkYyalDbutXM5QAY493CPNOr0g7xcaFIkoiyUMTQFQ7OkQAFU
	 LC5jSspFSV19FJR5n3FBsgpCPlWGgP7bO81JJpmZ9OsmaXr+NLA3y84vZ79rDUC8xCpJp
	 KlGiA0HFi9PWnHFEMdNAee+TcqXHC6l/JPpoq+ArxWqQZYR29wCJu5My33bZDr02glLkm
	 aUddfKAQIUMQIOTGrYLhaH1qUPFjUbfhPosqrEiH1tavWDapMKL/cWqrEuzulJM5G4i1+
	 PAqt0/dnvrkIX26M7e1+uZQP9rf5Ted4/k9Q2FbhblWvTF32P5KhvjslYqdx3aIOn7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUORGiyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EB0606A336
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 14:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EB0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUORGiyr
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so266025166b.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 06:38:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796135904; cv=none;
        d=google.com; s=arc-20260327;
        b=CpMHrBmCHXP3K8FTMhU9Ur1MH22XcIY5sSLdE+02hqSRhAX6NeG3nb2dBzHX/yNdbq
         3NeAiD/PkXmnvy9RpWZRhfxBCyltINWV8I+vVvrchOKLv6qZwENimUmvYO6b3RdneZxG
         AXi3d+/kjheh9cUufpJZ/IpR7oGQ47mlgKw5uFJqUgpcB1mu6VrGYBEyqha1x464lmkc
         2uGcKQT2s8EZot6DIK/5G09BN4Ntf/vMsZn7dUsEMv4DpvmVUf0wv0jcZ3IAXvq3NLye
         PQnb2n82bks7YDc4xRgMrbtSujEoG9M7HOzWr88AKC8U1Th09VcAhKjv+la+Ip2nc6hh
         a1Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OU/z0Hq9zAOykDmWKxbyt3pCwP/8KjzZLq/Qs52Lfk0=;
        fh=CBDJe5ddhVbGDJarbnLscu2qVnkEZvWNx/cj7f+8d0I=;
        b=Ui2XmOJugQAJRC3MketxwNFUJBGf/tlI7ikGnym3VRHykybpYPHHveBiW7CxLEOIit
         pQp4Sqow6vXr5VB3xvTbQztviBw2MtxcE0XvoRapkfsY5ozBa8bYsqxJNzh0zsEXhblW
         FkdEjLfNPmA0i1x8nqWKpDmpHaBDAbvkxFdSUmFrMhjYvuSov225xeGmJG6nxvV8Y4BS
         Q60iLFUS8nl4xJ5CtTn9F2UUydV80HmBGLIuHHK2tF2uUAtOeutUN9u4czo3jUu82oIi
         XydUhSGtIBDYW93qBGalxpNqsh2D12d7KloUZ3idv7z13gKoy1zCe5SM/ruRv2lcFgst
         6Q3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135904; x=1796740704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OU/z0Hq9zAOykDmWKxbyt3pCwP/8KjzZLq/Qs52Lfk0=;
        b=rUORGiyrmmqAetF8lCDVsvxzz6awx8x81frkYcQ2tj52zvK4X8X6MFcMf2l9fWnRJ2
         Co46DYK8xuZ/LyZdxB31TfPRzC/arvZDufeUh0Kj0cHZdWc658jRmLnIPaGQtA+tSXTC
         50iVDl71vGOwh4t+qcYCCfikWSB3kl1+bTI7tQXZy7YrbhjUJA4zcNrHPR0jqOJOUDHP
         KM7gEIHiikHLy6zS/waUEBO+NbM2d4k0r5XZL0wmVXOQMtXEpbFnLArlywz4KrLyzDBC
         6aD+ghphBdEHkL92GXXeRtWL82E4q8T8GydUiHRymZCcLkJTWlmpmqhdUIQN0P2GkS2X
         534w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135904; x=1796740704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OU/z0Hq9zAOykDmWKxbyt3pCwP/8KjzZLq/Qs52Lfk0=;
        b=RCExEQorqZHRezxJUGSWMCCZpKBjnT9kZgKsFWQTpvLWqp9dtg1CM0mCJRmKctsMCv
         Ak8zZw+TQmAl6F9JE8lUoTjUW0taMtun8xq4LiwNyyMf9NDIEqa0o+1wypYjvWIUYFOM
         Xvt4KYHY+I/E23V4On/4UxQjZS82w+e/RK8dQkwYk1fJHJjL0AJ+avq+hS7zmr0HnYvt
         8cQvbfpRq9mELEoNTqTR577JQyA/iZf4InAFzQXc/YXLhdwRnUL7GiAUq5auy/99sszY
         baTbHLh+j/7pFszSEllFvDUEd+77yHGAlP/uhM/QE3tt3LNmYHHhEJ7jhAMJf5syb5rQ
         2TrQ==
X-Forwarded-Encrypted: i=1; AL+hErG/gtP39tzeyHhSD7M1oKZyOtUwvNzC+7pzkU5Qc1PcH4btzxLFsiXvnAXhnKUnB1UDEN/sQ8n3uK4QSS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Alzb0Mz+/Pj8lxfUwGAeWSfSGmEbfLBHLH3jRh2M2VXq0VC8H
	sKL3hhkSV9vESQycBzd/6Vf3OiOizgIlNq5uASs+RkqbHZVGaaBGB/OUT2b6huDAkmxb2wSv7Al
	xplgBxuApiffDNraeBAqHaA8PQMi7I24=
X-Gm-Gg: AZFdTZdVPHtER7bkUhtilZ1t3UifLjtadISqrIrwzgXpS1UZhduIO4F8NfzXDEc2cq9
	rb0ixX1cMnsGz8FIehFu4pN+n/A/TvPI+Yc/7hQa6y6GfydZp32nRlM7mDofllz9GZgV6q0exeq
	Il2e06LqoHm8XRUpjcQeGj3hQXo3pcnOgWowo24D9FOJOnYXHI2BfK82tDAzbPKX8A6Olt3vMUd
	m5z+RUt0rbbzHPaSF8mcb9AuIwez6iuujHkZkPOsXuPu8MHemEMFg0zVIy461kGECR77XcCoOjL
	H1WX9wUY+0g2pt7oFJe17aTuovSQqechn8nHzoguiNmly0kKn3c5BhpL3LVj7DeOZftZ2ErZ4nT
	IxowfDfMQAt9UFJFksR3+k/BSqlxBemOHjJQ=
X-Received: by 2002:a17:907:9629:b0:c51:536b:b23c with SMTP id
 a640c23a62f3a-c51536bcdf4mr2531006766b.10.1796135903658; Tue, 01 Dec 2026
 06:38:23 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com> <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com>
In-Reply-To: <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Tue, 1 Dec 2026 20:08:12 +0530
X-Gm-Features: Aa3M54r8ZKittocHknXjZjJR-2VyvJxME4hYABkzZMCwYmOgjaf1OTZJ0GHywco
Message-ID: <CA+-x59bkvk6-T9tEayG65NpYrAGUjWEOkptttWhFEsEj2=jcnw@mail.gmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, Demian Shulhan <demyansh@gmail.com>, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ard,

On Tue, Dec 1, 2026 at 6:52=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wro=
te:
>
>
> On Tue, 1 Dec 2026, at 14:02, Shreesh Adiga wrote:
> > Add a crc64_nvme implementation which benefits ARMv8.2 and
> > later processors with the SHA3 extension.
> >
> > Usage of EOR3 from SHA3 extension improves performance by 20% compared
> > to the regular PMULL without EOR3 on Cortex-X925 measured in userspace
> > benchmark for 512 byte input size.
> >
> > Move the existing PMULL implementation into a __always_inline function
> > and instantiate it twice with a boolean parameter which controls when
> > EOR3 is used. This is only enabled for AArch64 since the SHA3 extension
> > is not available in AArch32.
> >
> > Use static_branch mechanism for dispatch in arm64 and enable the EOR3
> > variant when the CPU is determined to be not slower due to EOR3 and
> > PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
> > list to disable EOR3 based on Software Optimization Guide mentioning th=
e
> > pipeline V0 being used by both PMULL and EOR3 and V used by EOR.
> >
>
> How much slower does the Neoverse-N2 version of this code run on X925?
> If the marginal gain is minimal, we should just avoid EOR3 entirely.
>
If you're asking about the speedup over the existing PMULL version
with the 4x unrolling changes then from my libbenchmark test for EOR3
neon kernel reports about 20-30%:

For 512 byte input size:
taskset 0x80 ./main
------------------------------------------------------------
Benchmark                  Time             CPU   Iterations
------------------------------------------------------------
BM_crc_pmull_4x         18.2 ns         16.4 ns     42910400
BM_crc_pmull_eor3       13.8 ns         12.4 ns     56780209

For 4096 input size:

taskset 0x80 ./main
------------------------------------------------------------
Benchmark                  Time             CPU   Iterations
------------------------------------------------------------
BM_crc_pmull_4x          186 ns          168 ns      4408797
BM_crc_pmull_eor3        138 ns          126 ns      5618737

It also has similar speedup for Cortex X4 about 20-30% and slightly
lesser speedup for A720 where it is about 5-10%. I only have access to
Mediatek Dimensity 9400 SoC phone without root access though so can't
run the KUNIT benchmark over there.
This is based on my earlier work for FFmpeg on submitting optimized
kernel for CRC calculation:
https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/21651

I'm assuming that even 10% speedup is considered valuable and hence
have worked on this submission.

Thanks,
Shreesh
