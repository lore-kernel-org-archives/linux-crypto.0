Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137034;
	b=pb5UvluqsAyHJmOgk8O5TE/Tk9Nfa6EcbBzOmay9QJFj9FU8D8X5EN0dPiqOlamq81/K
	 ZubQr76g93fSUUw0tFJwYCL6l4NKFeCRnhWlhbkN1KpkRJfhIc3GbZcWKLGuVXQBZeUKH
	 VOFjZeN4Gc4sggiidEKV8/zArB2xJ22bundOKzB8AvA7TqrfgwhcagY2jrIGeFoadi6Z0
	 qQlithbnT+I4RT+B5KaRSs0+7TYfmm7NY75TLXFo2urkhsJzaWW7Hj4UgcYWU/jVvNGp/
	 BoHYmiZG46U9B4FGDBvYNaeVd1+0dt51FuH9PSLGtR3FUyWl8FueQLZ6lMtIM3eeBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137034;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5xvMTDCSSylzMVIg/zU+V4q99ZJjzC5cvWZkAvEA4a4=;
	b=4Wjj8XEIlCztBYLJn1LCrGQ697Zy89V4E+Z6B6ICXDUbGJM6W/biQ5c35s5shDbfGyhT
	 JQ0JryUFd57YS0Ga0QvODFgsAffQOS/4ZUxdqpYaeZuZwgVM4wj2aFOvca+x3OuGRgyzM
	 OXihk8FTXckaNgG4UpvWdeyQcpFTrklS01/XNoeoxZBP7py+BuoDQk4jVIUbDLDc4LpmI
	 4qO8WbTjng2ikKxrSfzPVCdVfDGPkf5aC2ZeArCHk0TUa+3wlBoOmEJ6KMXlow24qozeU
	 KDYjY+qWw3Ww3FZQKBF+Z/9aILKJgFFrND03wn3TifoDVeUeU4oV+yHrGon5sghVOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnzJaaUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A6B606A33B
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 14:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnzJaaUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2800A1F00A02;
	Tue,  1 Dec 2026 14:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137033;
	bh=5xvMTDCSSylzMVIg/zU+V4q99ZJjzC5cvWZkAvEA4a4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=SnzJaaUn62DVDspYrPZN3rphtCuwIbqQeZROJ4VswgfAWGS7STQv6Vum3exd9PUaX
	 qkYhLY7eC8bf79fOTE8Ke6cY+5ib4xYIjg6OlEgsGLgJXjPGzkOdVTzvhR8k/35/Gm
	 rjTKPPADosD8XcD8w8bedpeoBPffJDvD56q4N1k3Z/qFxvF/y0kPI19Iubrl5Mj3wu
	 sO3i7YF+aVIM2reKNeGbkwohHSwAjsI48Jx9zWMP/YPMZR6bQK+VASUNimuBkA+SHl
	 42knRbYxiOaABU+bcwLHCQJ1VYp/VEXWHTseiwohkK5Niquk94edJ2YQpTpFJnIRwS
	 GM09bYXCSa5Gw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5C5BC198003A;
	Tue,  1 Dec 2026 09:57:11 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 09:57:11 -0500
X-ME-Sender: <xms:RuAOa_ZdWdB-VtEaGFAWx1lD1dHHMHLu2lafjWl01CmUzG2vpAUKpg>
    <xme:RuAOa5PZzs7EdeUmsbnUdWwa7umcXNl0f2zHHatTEcuqZhVTUH6TclwU92hF_KLCD
    gTJRYpS_UFfQyH39h2cKeGQPCQtesQv7Hy5SiqxxTLV78PIehnDI_Cu>
X-ME-Proxy-Cause: dmFkZTGucU1BANf/GJ44kEcz2FHbrYfLx49AHzuhp0ujPCYwCmPQUS92dWvFQJtBpZdYCA
    YFPKddEBiuNU/zXWirSAiBzhsUILinhyie/VjlZdSvsD8I/9bAQJCcoaCE+LZ1KZM4Kd/s
    aQ4sK9k/oc4TXlo10to8D/NYURwby1ifwvSzieottOnV9FZpPa20R/3aiF8WwGShXxukrh
    Y12GtJQ/HgKRLssV1U3P8Y1m6VqxRCeQWJfGaUCCFT171TPYyd4JS/WXlJMcxUXbj86YZ0
    ZEhGdKRFhZyJzHNV6nAAXfi/KVo/PsfLbbO5cVMkLp8VS4Lp4j8997eLmrK7mTwgcwiPGI
    ta4QXqaYLhf5xIk46FGZ/XI81O1xpcnHZw6lp4FtvHIPiOz+x7WlcFdnrVAceaM+ASYpEc
    Mh71sYHjdFMxLLWlgfR9s207CLTRHqE9697u+wEXnxJgKSk9fqqSHI1RTHz2fCwXLf45m7
    Vf/h1QsEnBft2MBg/Yt9LGWVqxmZ2nVpqvhAGPNfyQcrS2q5aupQoNEORH0/x0w5rcb4KN
    PKeNAit03iXuVqnyWvX88h0CPxd8iH8JS6tDrf9iC5akVqyeu9J4iR6iUvTaj6Ojl4/Cqv
    IACFuUOH0tdrEN79fPsS90j83SA3wkVPNmpd5V7Gs7XTxyF6xhLl5csm3uyA
X-ME-Proxy: <xmx:R-AOa0DjrSB_ZMxZBfVYHKlHCNLhlhU5i-EuJez7vCkoEUEAn5Eyew>
    <xmx:R-AOa0VQVfxRZGCJdM2oA8-5K7WhXgTh7LlNaS6y4V-KX8-nTgEwYw>
    <xmx:R-AOayBhTpmvbhwMncN2NES3PEa1svRzS_4KCPdNCxYXZN7IgobUeA>
    <xmx:R-AOa39ouEnAb1I_CsCWuTiVz-H26B9rkG0x6-ZXIMp1UPbFnHlr8A>
    <xmx:R-AOa5GrZRCIceLrazHiq241gjKx75m5xdVDfIXugCV_acE_Wx_XpgOy>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0E6F8F80096; Tue,  1 Dec 2026 09:57:10 -0500 (EST)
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
X-ThreadId: AgJ3_OvUFyi3
Date: Tue, 01 Dec 2026 15:56:49 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Shreesh Adiga" <16567adigashreesh@gmail.com>
Cc: "Eric Biggers" <ebiggers@kernel.org>,
 "Demian Shulhan" <demyansh@gmail.com>, linux-crypto@vger.kernel.org
Message-Id: <99f8ab26-4e80-4baf-870a-002c82a5c389@app.fastmail.com>
In-Reply-To: 
 <CA+-x59bkvk6-T9tEayG65NpYrAGUjWEOkptttWhFEsEj2=jcnw@mail.gmail.com>
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
 <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com>
 <CA+-x59bkvk6-T9tEayG65NpYrAGUjWEOkptttWhFEsEj2=jcnw@mail.gmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


On Tue, 1 Dec 2026, at 15:38, Shreesh Adiga wrote:
> Hi Ard,
>
> On Tue, Dec 1, 2026 at 6:52=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org=
> wrote:
>>
>>
>> On Tue, 1 Dec 2026, at 14:02, Shreesh Adiga wrote:
>> > Add a crc64_nvme implementation which benefits ARMv8.2 and
>> > later processors with the SHA3 extension.
>> >
>> > Usage of EOR3 from SHA3 extension improves performance by 20% compa=
red
>> > to the regular PMULL without EOR3 on Cortex-X925 measured in usersp=
ace
>> > benchmark for 512 byte input size.
>> >
>> > Move the existing PMULL implementation into a __always_inline funct=
ion
>> > and instantiate it twice with a boolean parameter which controls wh=
en
>> > EOR3 is used. This is only enabled for AArch64 since the SHA3 exten=
sion
>> > is not available in AArch32.
>> >
>> > Use static_branch mechanism for dispatch in arm64 and enable the EO=
R3
>> > variant when the CPU is determined to be not slower due to EOR3 and
>> > PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
>> > list to disable EOR3 based on Software Optimization Guide mentionin=
g the
>> > pipeline V0 being used by both PMULL and EOR3 and V used by EOR.
>> >
>>
>> How much slower does the Neoverse-N2 version of this code run on X925?
>> If the marginal gain is minimal, we should just avoid EOR3 entirely.
>>
> If you're asking about the speedup over the existing PMULL version
> with the 4x unrolling changes then from my libbenchmark test for EOR3
> neon kernel reports about 20-30%:
>
> For 512 byte input size:
> taskset 0x80 ./main
> ------------------------------------------------------------
> Benchmark                  Time             CPU   Iterations
> ------------------------------------------------------------
> BM_crc_pmull_4x         18.2 ns         16.4 ns     42910400
> BM_crc_pmull_eor3       13.8 ns         12.4 ns     56780209
>
> For 4096 input size:
>
> taskset 0x80 ./main
> ------------------------------------------------------------
> Benchmark                  Time             CPU   Iterations
> ------------------------------------------------------------
> BM_crc_pmull_4x          186 ns          168 ns      4408797
> BM_crc_pmull_eor3        138 ns          126 ns      5618737
>

Not sure I follow, but this seems to suggest that adding EOR3
support to the 4xPMULL code is 25% faster right?
=20
> I'm assuming that even 10% speedup is considered valuable and hence
> have worked on this submission.
>

Your contribution is appreciated, of course, and 10% is a worthy
improvement.

However, Neoverse-N2 is similar to Cortex-A710, and the latter is
widely used in big/little configurations, where the MIDR based
logic does not work.

I'd prefer to just drop that logic for now, and enable this code
for all microarchitectures (assuming the 4-way version with EOR3
does outperform the original code on those cores)






