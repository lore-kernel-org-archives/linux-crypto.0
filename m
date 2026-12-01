Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131376;
	b=U7FAJSf6Txck2207X1gAx6HbDrVsQxK/p/icgpEh5nKa8+FwfMqj0E0f8AnaOhoprpPf
	 +Ax479x5VzEfgs4yqQYBlQ5XCPXARtTD0EybJLrON0XcVvVPA9SqflWvMZAPBnB0jJVXf
	 +tk37dgIaWg4xgCZq3aRw/KAqGCh49K5p39Wqm/bMpz7lO+Ox+AqQYp94q6TFS5s8oZSg
	 CvamyZRnZLV2ym0oxIQCm6Fi8BuRT7LZywBigIHLxk8QGqV28NSzaZw2g2jnVo3MZKpdH
	 6qrgLoICae/Tg8HMViwNFef0YFQHygjgXXY3kqib8gXKAK82d9sN48UDuXJ0JPqs/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131376;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=vdCgkpiCBczNeochBp7IGTb/8cHn63hJbssbhzeK5eY=;
	b=rr9keac3uF5LOTd9y4Y/GmuJPCEViMlDvaNl0D+QTuoT6wHIRnZzsw1yshFPdh9FM2Yl
	 b/UBTwVZdGiHXpD6xi1eNNZabQCRo8w8ATg/f8qsXwuF/GxQJgnmLwTN+wz/8AIV+ayX+
	 rbDMxInaBMEsAGZLAMzfZqD+7W9yt1BfsUidzOVYKgzWcO3Sj71JBIIoeim0KYLfl6mgB
	 OiF4upT1+SOwW29EdXgrEavi2vH/Dp7G5CAx+YhH2Imn8jXJQBlyrH88xIhVnnIntMMf2
	 9E0oQ3VBGl5JOmP6OJk3ykMDQXKc/Furt76EDE+q//4glBzBAgd3CzXhvvVqpYApLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B386/L4s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D52606A32C
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 13:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B386/L4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C507D1F0089A;
	Tue,  1 Dec 2026 13:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131375;
	bh=vdCgkpiCBczNeochBp7IGTb/8cHn63hJbssbhzeK5eY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=B386/L4sfctpGFRAwZhewu6JuSWh0vo09ZI/RXtKYgp/bfF571Adrsvnr31J1SoIp
	 7Wf7MXIjWZZe0XDZM3ogaKs7BV7GIRAKCICM9cfWDaOTrMaCrJhc0Sf2gVskfE9Tru
	 zJ3P98cJMeDF24kPblSHylghLIP4Jhf2RDuj8M1vsNdfYTpy8ENEdB8LPbU40rOOLr
	 gRijVqh6WEwrFIR6QYiJrPOanZxp1yzx6uj2wrfwjVIz+mP6I65EslW0pK3msFXi3D
	 XIUUrRdq+23zcr5SZQWMlCSAEwCW1QHCG/HbGNhyVXxZbmp7wzhnhdZv9QzJSxsj4f
	 6fb3NG+I2/tPQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 1051A1980047;
	Tue,  1 Dec 2026 08:22:53 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 08:22:53 -0500
X-ME-Sender: <xms:K8oOa3Kl7fo3aNRAfJyr6WvkZc3KHcChTp59S9ubvxGl0CwvOs3eKQ>
    <xme:K8oOa1-xepb6ofuUMVOWp1JceM6OrO57lJQQMqWRJ3CoLo0n4YaqO3_NRe3S-g3KD
    dUtXVDcLEtqPCkrK6KRrD_0a767pk2kUyxAm7EBR1ElcPFcsFSG862e>
X-ME-Proxy-Cause: dmFkZTGSS74pg1Xi/3LPUqT7DXo28EdaZtg2VsQRrS1DcLZgrkapAodNG6AY95TXlPCVxt
    Eb7YBpKO/5EPyconKh4mSi4JPFgJ8YQ42lbFO+IXq2/hJswLxgwth0nC+vM4khgv8BZXVa
    1m7Qyg1yDg7xxc16UGrLMIwxAYqwgwkJaozzGN4OMian8cOwCg8atednk+NAAgUc+7C8aC
    jagb0aY7mI8gcbEVBoqdtOwP3rEkmwpUkGasT4TtGvRUGv7PtpyDIKjCCXbg70pOlKP0Cg
    1VBoK7RXIY1hc4mhN2GJHhwJ2mZFTbnPvjLy2AP/0/8m+XBdfVndGiu5D/MrcumxxGHrn5
    zFVW5o1dJoJnyvfqffAj26H7fMnWUh6hsHdn0ZrQ8GxD+AQWWMRMT5pu0FFsyxcG+TcKcH
    hthLixQsonIE5AF6rW6q0RulReX94PAaColVv9dKSp2jwmHdzHB6iImSoj7UDTISEieLQi
    KyeNR3I/7mrFoh+peodnvUWFc/wuccXHqV30x9SBEssd84KTg5B0AI7bGw/Gb+KwcPg9xP
    4gTFzwf5/WaUybpOBFTCRA4/0sZDyY/KHrfSSXml8c7cpEI9lFgYX6XrIsHUj0RjIA0H+b
    Zk+rbp24BVlr2GZY2GuBAXBLYPMZqJ8/SQg5yOdzdZ/t6miUuqzlKVvIo51A
X-ME-Proxy: <xmx:LcoOa_x47UN1KeN0rstNt9oF_pCG_JbL-H_ppYcK0OEMISYLLe77wQ>
    <xmx:LcoOa1H5PjA-Jeo7cr1rOtyQbCz1YW_gCS0JYGQE41-OX1TuijOCEg>
    <xmx:LcoOazwjvOAAByv-rIY70NVWktr0WzCGUI30P1L19OIZ3wW9LRwm8A>
    <xmx:LcoOa2s2qYm8fO5e94zDikCR7_nJaLd_Ci38SI-7hACjM2PWKRZ40w>
    <xmx:LcoOaw1hfyAvDnvJDhNOW6uchV53zMMDymalMiOPn0TIEqW8w9_mlOA2>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CE93EF8009A; Tue,  1 Dec 2026 08:22:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 14:22:31 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Shreesh Adiga" <16567adigashreesh@gmail.com>,
 "Eric Biggers" <ebiggers@kernel.org>, "Demian Shulhan" <demyansh@gmail.com>
Cc: linux-crypto@vger.kernel.org
Message-Id: <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com>
In-Reply-To: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Tue, 1 Dec 2026, at 14:02, Shreesh Adiga wrote:
> Add a crc64_nvme implementation which benefits ARMv8.2 and
> later processors with the SHA3 extension.
>
> Usage of EOR3 from SHA3 extension improves performance by 20% compared
> to the regular PMULL without EOR3 on Cortex-X925 measured in userspace
> benchmark for 512 byte input size.
>
> Move the existing PMULL implementation into a __always_inline function
> and instantiate it twice with a boolean parameter which controls when
> EOR3 is used. This is only enabled for AArch64 since the SHA3 extension
> is not available in AArch32.
>
> Use static_branch mechanism for dispatch in arm64 and enable the EOR3
> variant when the CPU is determined to be not slower due to EOR3 and
> PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
> list to disable EOR3 based on Software Optimization Guide mentioning the
> pipeline V0 being used by both PMULL and EOR3 and V used by EOR.
>

How much slower does the Neoverse-N2 version of this code run on X925?
If the marginal gain is minimal, we should just avoid EOR3 entirely.

