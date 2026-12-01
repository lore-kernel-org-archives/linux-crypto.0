Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141634;
	b=wShh6QizHpTC8XIUvHTIU/tNo2Gv0k/J+XeHT84Lb3PbsN4+0BKsdMZjROXUZq8m29PR
	 pyQ+CDXBdGzwLBS0RWZjPNw0RmCFXigDHMGRvMQY/dnC6umVNnYAfil6TgEO2jVWv1Iti
	 1+kth+/fRvHDSIUwtZaqPPbbpodZ7fHwwD8AcxoI6m9m7UzpQ8CALtrhN34OMt4NSa5JT
	 iec0ObFpUaD5w2UoKdWYBvOiRrtNJuSS1uiyVUK87+T+JFr79+pDl37SmEfvD6dnK4Mzo
	 ZQZCkcpJX/N44kt2FkDgO5N7oDUKLKBg8vnXQ91c2+0HYq7sgz+DLj7F3yeUm0KfycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141634;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=KVz5uBej83AJf63d9wXcSpK9/STcUsIVMLIPUsLTr80=;
	b=YWimWtHe3jwq0RtNfQ1HaJmFtjailYvg8SRGUUgsMS0nFra+Lh5h6s/KFVMvQsSYdT/6
	 iNorcpxO7rMEDYEDPitucOZUor4i3KE3zwZniLDgB/ifYIwBgBg6EqsykksePezJAUpiR
	 2oIdE5WimYjxMPuSddB+2NvxG4GpTtra7aKgllsToLIyDdEbX386tvShXJAbzj37JuBUf
	 X9c0dCV8DLIZfROPjgA3vXtQcgZDx1ucPVo/L0m+CN2YIX4KyuY0uJJwReu5TNk2nf3/j
	 gd1cFz9DytZA6b27Fb2hi2/UJXp3pLAYaCVp5FGb+2CfbFl0ZvZqJVZl1CWhsEjLFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T1HAp5/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724D2606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1HAp5/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28B01F00897;
	Tue,  1 Dec 2026 16:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141634;
	bh=KVz5uBej83AJf63d9wXcSpK9/STcUsIVMLIPUsLTr80=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=T1HAp5/LbFFUH1HThJUeh19acCsGd+h1VLhywSfAG1wDUGf/qJldynZUv0QYNxgfN
	 +OiKGA5ektZLRT5UXxZ4LfH/p0fEnGbj1ry4lsBLrN/te4kOyf3sYGeSKXimVjV7xx
	 SWCkrALjGl0mj3acnXBEVA37SaP2S/ERsjBjAFQ4By2mHGHA0VvoqQcnUQpfQ1znmo
	 JI0dbFSPc4fi5Z5RA6b0FsTqsAkFt8vLC0zPgRGY+2ncpM0KoZm2WD027YJxZ1Q8pi
	 +dTpXojlxQChm8X36JItrAptFvXmDGc4hXtwuJe8JfwgVxl0kbG7kDZpMjrxUVvnDr
	 VXJUBJ9iugk/Q==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id F1EF0198003A;
	Tue,  1 Dec 2026 11:13:51 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 11:13:51 -0500
X-ME-Sender: <xms:P_IOa8Bv66jCGMnjAsiRKaWkdXl8tRKyiTAs405uGe4d2T2pTB3nzg>
    <xme:P_IOa5XoM9M6CWMSZB7kasPemFtbmRf27uM-QLl4gwHyeIoAN3nSNQyz-9-alyVPc
    ahoQfps3GKEirZI771DnDR6DWKoaSFUDNzfMtl18vyTXMvQyZ2EMEDR>
X-ME-Proxy-Cause: dmFkZTEToKUwr91FpXM+9fko85C27rvvKooCoQpFL3/xkvobTWZzAr2A7dt5MEXmBlXffE
    IY+EG1Qckx03d9wWNFLVGKL7NaOlP0LT6hXLRwk6o0lmhz+5IyExFToBkXrZWzEUFKV0Xd
    prakSBCgAh6CnbjmnEKKTbvkGabfau9MixTvo4X/IicE2zw+6qWCM0Cnf6pTyg5Rv4VbIv
    DtL6zndXr0VHQ20ElEXUgoIqrOUZshnqKvosVYlW5M9hsiaTe0AmhUvYpXzUHNN56TNBBH
    F6y5lUuumF4kSC+y9UIJ1JaOFfYZxFUnrHiwA5ZRs3Vxc8z1nrU7uYW1EVTvR58h1APolF
    8yMrwgY1QI64jQgMIu9xxCW5mDG6O9Rw1i1WAS+9cdVzbWyRNiMefA+ZgdOr8rZQ9co/LC
    ZLaZJc9dQ5mmQRdN+JjQEKkejshSLyof7tpfleiyeS1atogyMQKJUS7V7/ojqVrCQp+a3Y
    9aZMrEvhGJJBuMEvEg771BUZ3/lBuR3IEvYlncJbH5KlIHP65FJV6h/U1Vuky5VNFJeEYT
    NzA/HBWT3FZO8tFo+Y1obwFUcl57mX/B6mrPnhKEqIfd2x2xOqWOr/JScxX+Nd2tPJOdNG
    E/W5kBqAswJPi3fKUk1TEihSp7wNmHp6I6DQojQy64JCtdvPk0i69ZJfoNfA
X-ME-Proxy: <xmx:P_IOa2qpwGmHw2HxssNW4m_qNK_DG6Lkj7A1cq--SrUSsbENgAJb_g>
    <xmx:P_IOaydsFRLtG-ukvANT0tMq2oG_-XKg7qg1tQC3cn3zh02P8vtE-A>
    <xmx:P_IOa1pMfyXDQM_oaW32032aJ0tWT4oRssfy5C7pk0gHNJ_75yWVqg>
    <xmx:P_IOazGsWhM9cJDCyrbILzDnXvmRRVf6K6jhChYl6eHkZ7PUqIu8bg>
    <xmx:P_IOa1tqZneKoWzBB9orrs4pxlm38teKCHDN3Ly2ORL255W7-3OoTYyc>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 11F59F80093; Tue,  1 Dec 2026 11:13:51 -0500 (EST)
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
Date: Tue, 01 Dec 2026 17:13:30 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Shreesh Adiga" <16567adigashreesh@gmail.com>
Cc: "Eric Biggers" <ebiggers@kernel.org>,
 "Demian Shulhan" <demyansh@gmail.com>, linux-crypto@vger.kernel.org
Message-Id: <7daf2346-f017-485c-be8b-a18139addc92@app.fastmail.com>
In-Reply-To: <bf801287-53fc-4129-81bb-a67bddb5ab61@app.fastmail.com>
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
 <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com>
 <CA+-x59bkvk6-T9tEayG65NpYrAGUjWEOkptttWhFEsEj2=jcnw@mail.gmail.com>
 <99f8ab26-4e80-4baf-870a-002c82a5c389@app.fastmail.com>
 <CA+-x59ZLjoR3eBnW1XKg4z1_pg7Q04pP2PmyE3DdO_NxbfM5+g@mail.gmail.com>
 <bf801287-53fc-4129-81bb-a67bddb5ab61@app.fastmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Tue, 1 Dec 2026, at 17:00, Ard Biesheuvel wrote:
> On Tue, 1 Dec 2026, at 16:53, Shreesh Adiga wrote:
>> On Tue, Dec 1, 2026 at 8:27=E2=80=AFPM Ard Biesheuvel <ardb@kernel.or=
g> wrote:
>>>
> ...
>>> However, Neoverse-N2 is similar to Cortex-A710, and the latter is
>>> widely used in big/little configurations, where the MIDR based
>>> logic does not work.
>> Correct, A710/A715 have similar pipeline as N2. My reasoning here was
>> that this nvme crc calculation is more relevant for server side
>> datacenter cores which appears to be homogeneous rather than
>> big.little systems where MIDR based logic will be accurate.
>>
>>> I'd prefer to just drop that logic for now, and enable this code
>>> for all microarchitectures (assuming the 4-way version with EOR3
>>> does outperform the original code on those cores)
>> Based on theoretical llvm-mca analysis comparison, the clock cycles
>> required for EOR3 loop body was more than the 4-way version with EOR
>> though (about 12 cycles for EOR3 vs 8 for EOR). Therefore I am not
>> sure if EOR3 will be better on those cores and I'd guess it would be
>> 20% slower.
>
> 20% slower than what?
>
>> It would be great if someone with access to the hardware
>> could confirm the behavior. Dropping the MIDR logic is an easy task
>> and I can do that but just wanted confirmation if the potential
>> performance regression is not a problem.
>>
>
> Are you saying 4x+EOR3 is slower on those cores than the 1x version
> you are replacing?

Never mind - I got this mixed up with your other patch.

