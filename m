Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374066;
	b=kwfC0PBu3IBnV1mXgYlMSbh+2hXBMVGHEDRk3V/OTzmYnyjjZMdkwo/08IE0kfNffqO+
	 N+ZtH5NZAP5i6x8Us/WBh3Jy5ghcR3vYV+oFsyRVy/HaazV7W2rNDz4Wq89Shs2IOwwc7
	 MPgjH8dQnWD8AUe3FgzqAq4zJXFlok3Pr0Ms1aqGkv8MaSbAw2pcfvIpiaQ5YTyL9snK1
	 7w5DOvZR80OLD5yJ3XwexqtypGUAoHbH3KhnALNuwy4aCnSUYZ8iOoZ/pL9s4OLQC/q70
	 3D/xvkAseKYd6NRRWGjIVpp2I3vXifkZ+xUQtPJF3n6OOhicPzwGBjkS6gEdoQb0isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+e7Ofo1MQpZtcdbPZL14JWHEDJJmNwR+YfUzqVnHhYU=;
	b=GC7xBan41PdZzvhES0eFN8/Ue+nkHomMJlayYIhT8kw+Kw5bJG00/0TJ3h1CfP805v/R
	 UwDl20ZEZKUD4uPfPbywhmn91LfUB1YvaKQmikaup6N3tEu2OMZz5gd/TOaet4iAtEBeJ
	 fUb2aTRPLOAF6An9TEVqeGdKCGOMQlnOo8FnRdRFb5HNLHPt2HibYI5gF8clSKu0b9S+e
	 dvQiWvNIstslSgAWs2zbruFBr/CWhrC/Hz0ukXJYM+u1xqTQolg7EXniOk/217TidFUdx
	 sEOG3ZQwfJYAsWzrC/iYw/8wrWBq/t6QVA/dASc0IhXhXQdG0weyPrF5q3aqF5MyOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Dk+TLxCR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="J2KAFig/";
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C2D606A681
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C2D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Dk+TLxCR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=J2KAFig/
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 86721EC01AE
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 03:47:44 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 03:47:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796374060;
	 x=1796460460; bh=+e7Ofo1MQpZtcdbPZL14JWHEDJJmNwR+YfUzqVnHhYU=; b=
	Dk+TLxCRphDy5rmXKHQdGvJTkdti8fs5fUNLMnvYjgukiTP+WTCu7Flza5RTx9vv
	1KQj2wUzNOQ4rnudgyKViQ3KoZrgsKF5uC5XXuo12IQ43TWgOwwz8RUYkRvV4Jo9
	Wggv9oaLGnMuvD8ezyvHo6Hnd7Yz4/ZpAhPwb25HCw/spdGU7OIwSbnmkATYkPHS
	TMWBqBRiqgmm2KZaEgs83xRcJGGaMOTkZGptASM7FPcnTbulvpKiZgAJKgNaoTv4
	OWMyf6cApSbDJMgUqZoBtrBHPNnOXvI8oGp1jCoj/3rR6Ltm2mv1iVoRt1oXLWMG
	mEb5D7Wmb6tnA5K2gyu6Lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796374060; x=
	1796460460; bh=+e7Ofo1MQpZtcdbPZL14JWHEDJJmNwR+YfUzqVnHhYU=; b=J
	2KAFig/7L2xOe+izFUAiIctyHv0kTu+YzO8YOPFr+yB7senfATKnX/RbGuz3kwBM
	2MBYrk3ibNqrdwale++gCAZ1k0Sr6PTq6o88toiykW9n3UMVsdaaZ6ISPv6u/EzA
	J1Ss3qTdedUI1qXnqOtoDaAp+Ou/QC+vNiv0xdL+evS1u6wEZRdHEaML9FzbR/8H
	0M3a+ycK0jrGpAjZvh9uivs1iDu4xzAqWgeor+qih8uWwxqLu4zlIGabhsHvr4Dx
	PoEnjPPrnIx2gGOj7qqL2+lXYOQjAOZXr5Cr70ShV0O7AwtALuZOYAFaqH675pRN
	Mug/9hNp6vWtxJMe4xE0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796374060; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rU6Aj3CESu70Imt6TgYV6vydsAfrk9pp5TPXJHBOJNR5Dhi
	S7epGdbleZDUC1Hr9TI+QexqAyo+cbUxLckf7jN/ILkuAqzdwefRc8l8gSkbZ/Sm
	2A8kZBRDKVRvtBn1VrMmGxXc3px1q/YWYgG7umugYinvYObNCcsasGqIpBgsYL6f
	UmG/6m1I/Z+6Jepz1bWAlgVOuUY13t29HDILKKnZFRYmj9MxF1z7SvfCyDFX12Ql
	dzW/hXA65MOQG0YjoS1dH6rU0RiWddIZsDtJrs6SxCQcgoaSNcojZBoSPvbbQSIk
	tn1lTtEmV8E9njYQ0LwdMIwVWkGrrMHTL9xVV1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1IPjm+2oHF+TJSCUpreuGX5wgHyFQlNogFpwM3LtEnU=:oNCoOpxoJ1koQ5uHXpOObxZX5YGUWdVkwbJF/UROXk0=;
X-ME-Sender: <xms:KH4Sa4qLb39QAkXgVEvwtUjNwic_i_ROxQ_plaiI1-wb54JiDc1cOQ>
    <xme:KH4Sa5c5o6QYuoybb74T7GpmcxFaDBBqi6LV4APSfdSN4XrybWNeRiFknviPMJ1Ss
    qfSyZRt6IfioUoHUPn2k4Akl9h2106MjEmpPdQ3QbgxpxH5QB49R8Qx9g>
X-ME-Proxy-Cause: dmFkZTEJTuJZD8spVvkSI6YvypNpnSu5yiiN3zv4lp6gsY0WWZIJX8X/CVrDCH6PP4Yyff
    lmaGHaYiti/RefMBiqwhqB+AA4nbV+FdXmfMslaYFBK0EVpkMWUtnNTDAQvqaeNssfdYjC
    9eX7Ns9b/OJZcNfMWa0exK6SZADGQ+/blyGcEqoxEsD7IUFZv2pEYoCOv18J0G46+13rR/
    jzmwPiE1LFr2zzzSM9vJ/qFYkAQEaO5POqp00ny4IbgXXmaGeNUjPVzZ+ztxOgB+pWu/Tp
    2qLYb1UWSG2b5DjkqfmCW2aosrnmHzSy2o0sQ8MSNAjVdUu3gB8RALY8d15LLPBp6Lt2mm
    XQmYYd1sl6OUm3k2s4/HG1Bu8DH913s3PXygNja4JTc8/RQgiO2K8N6t+KrnTsLC84eNAW
    65BVT0gBFbGyG8sMmGLSo6V03w8zkNkyo9g/O8eE2L6HayNjJtHYzPE2teCGWI6BjXzMbp
    3rxNw19LBF6Z6hZKR6CPkjIyWoqWWETw1ydXGzcSiPcf4DDypwTTkgwi8CxKkDkuIW+29T
    xeA9nxx9XBy9tKGW7dWhgj0M4syxMiUudTwvFIiG6ulSBT9CSeW+3ynPzYYFFbxqPFi8Bi
    pblq+ktqXJDt8BBQak+jVj/XaqAHjkikcJ7jp4DTJ6Da8b/cjoz2vqwkqhmw
X-ME-Proxy: <xmx:Kn4Sa1nM3k0uQZ0lf38xVdo6bDal9SHQxgEuFyhqhZRalJ8WqZYKHQ>
    <xmx:Kn4Sa1ytDfGWilSAIfMw6wVh0jyA3fNDLs9N1h-sS5gsEAKpYU078Q>
    <xmx:Kn4Sa_6n4wbXILVQ7mF5xqSuaVu8vQBsv3ljlzOtO-ppYmDhE0rIPA>
    <xmx:Kn4Sa1Vxpqu402EN1s_jiMsegVho6sse1tg2CEUZJWQxAhr0lqz_9A>
    <xmx:LH4Sa3MNX-Q3UQsCSbYd__r4s4uEsuUmeicrnXfM7y6F0VeAlSMnjfGR>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7BD8032A0099; Fri,  4 Dec 2026 03:47:36 -0500 (EST)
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
X-ThreadId: Aklw5chBCjt-
Date: Fri, 04 Dec 2026 09:46:26 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Eric Biggers" <ebiggers@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org
Cc: linux-geode@lists.infradead.org, "Florian Bezdeka" <florian@bezdeka.de>,
 "Gert Robben" <t2@gert.gr>, x86@kernel.org,
 "Paul Fertser" <fercerpav@gmail.com>
Message-Id: <0d0a9545-980f-4feb-925c-1c0ab9b675c6@app.fastmail.com>
In-Reply-To: <20261204052433.2864924-1-ebiggers@kernel.org>
References: <20261204052433.2864924-1-ebiggers@kernel.org>
Subject: Re: [PATCH] crypto: geode-aes - Remove driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 06:24, Eric Biggers wrote:

> In summary: given the lack of evidence of any current users, the
> orphaned and discontinued status of the platform itself, the remaining
> bugs, and the presence of well-tested generic implementations of the
> same algorithms, this driver isn't worth keeping.  Remove it.

Hi Eric,

Agreed in principle on the removal, but it is hard to tell whether
any of the remaining Geode users would be broken by this given that
Geode support itself is marginal already. We probably don't want
to break Geode users accidentally rather than deliberately dropping
the entire platform support when the time has come.

None of the bugs you mentioned would have prevented it from working
already, right?

Two more data points on this:

- As far as I can tell, the OLPC XO-1 as the most prominent Geode user
  decided against disk encryption because this was still too slow.
  While there was extensive use of crypto features on the the OS,
  I don't think any of that depended on hardware support in the end.

- OpenWRT does support a geode image with the crypto module enabled.
  I found two reference to using this for disk encryption, both for
  the PC engines Alix board:
  https://openwrt.org/toh/pcengines/alix?rev=1520110574
  https://www.twam.info/hardware/alix/using-geodes-aes-engine-on-alix3d3
  Apparently this is usable with the crypto driver but not using
  the very slow CPU for software AES.
  The Alix hardware platform was actively marketed from 2007 to 2017
  when it became "Not recommended for new designs" and "EOL" in 2021.

Paul Fertser enabled the crypto module in OpenWRT in 2022, adding
him to Cc in case he has more information on who might still be
using this.

      Arnd
