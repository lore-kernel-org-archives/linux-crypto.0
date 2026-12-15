Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.77.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315450;
	b=VDk30lLXuuI2Dbc56MybQqTBGZXmOCEk1Hfol6xcTTSqvaIr9POE0Dbe4ba+eMfr355a
	 w/JY+Xppm7pXU1/Sjr28kyP1lcmUf3AgFhPtQOlyxgRTZx8W9s9eIMNcMA/Nt9R6f9kcj
	 A/2sIMNwRJSCoYNHqCITkF6CiGL4Ub1+cAucZ249DIYyHSWfUvnORZ0JJRPGdb3s4xbIe
	 l8AtArozds0NaTRvw2Sru0BFa4zpfJB7kMUtyv75vymFxJE8JBcmexDmtJhkk2GlQmAtJ
	 KgpxkyyM604dBOkOk83T8XJY3WvU2sqs7LeemZgqv4mGF6HtU/BJdOpsbr3dwrhi3Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=60Pwu8q5OSJxRBePuwVhCOLaUOzOxzETeFAOtrBRwNU=;
	b=HxI/537oxi5wTHnLZICCp8hlxtyd/Er0VCNxYysNiW23hyDfbD04ObpXPE68NZJNDEIs
	 poAvfpEldtH8d8tVS2xe6YOzvQNPzmvPWvFO17OKBJZhM0autJJIIS4OGvvw0cI5rOIe5
	 lduEvVcqU+1tgyl4mIvtULeijLaP68eG9DfdBzClv9jQDymm0YdVMWrgU8Me7yJ+DmJ4p
	 QIcc8O3kjO9ixI1nex1D9KS7W99slXpd6odepVjb/QhKFjyefirVwRBLiPSwmpQFZbUci
	 tMRbr6snDf/MsLvd76PXpUHYECShb2qEZH+PnT6Ddme51AKdngWHOzvJQmzLNQgZBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qwtKtqMS;
	arc=none smtp.remote-ip=77.75.77.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.77.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFD9606A31D;
	Tue, 15 Dec 2026 06:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qwtKtqMS
Received: from email.seznam.cz
	by smtpc-mxc-5dccc5fb47-zmkz2
	(smtpc-mxc-5dccc5fb47-zmkz2 [2a02:598:96:8a00::1200:593])
	id 03a4e0d7fd50527d032a6ecf;
	Tue, 15 Dec 2026 07:16:53 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797315413; bh=60Pwu8q5OSJxRBePuwVhCOLaUOzOxzETeFAOtrBRwNU=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=qwtKtqMS6JVD0v1f+V0LG5LGsxoXAEj2eOENCa7cs4G0ZuJo/VKEVhwPH0abuZMNq
	 THJ171eXQ0j8VeDQpo9+2a43nATaoaqeQ4wUo4Dr22UQHXLRrke8hv3MsHPkKw0zDY
	 0RUZ1ldi4IhGfow3halaG8EgBtjpUdtIHlYOSw2EBtylzhPgZYKcGnrJdpgPjEgG+M
	 L0lwjaimtXA53QJ9paH8stp+fEoEdsRrBXkk1AuZ/P5P6i+qOGsAWPvOYv5voZ7Zxq
	 zNCmb+iHhUE4eem1WH+NRiA8CoOfcLh+je2rDUJ/xRXupi7P5TbewX8FJeXgvcUy9e
	 8GVHUNCiVi59g==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.42) with HTTP;
	Tue, 15 Dec 2026 07:16:49 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Frank Li" <Frank.li@oss.nxp.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_3/6=5D_crypto=3A_mxs-dcp_-_Do_not_map_th?=
	=?utf-8?q?e_bounce_buffers_for_each_transfer?=
Date: Tue, 15 Dec 2026 07:16:49 +0100 (CET)
Message-Id: <Wg.ZrLL.6CbparHR9z{.1h8DjH@seznam.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
	<20261213231310.397182-4-tomaspaukrt@email.cz>
	<ayAoFx4kz1K4yl2v@SMW015318>
In-Reply-To: <ayAoFx4kz1K4yl2v@SMW015318>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.27)
X-Mailer: szn-email-ebox-5.1.42
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

>=C2=A0Suppose have performance by this patch. Can you put some test data =
here?
>
> Frank

Will add them to the commit message in v2. With one request in flight on i=
.MX6ULL (throughput and CPU time per request):

                   before               after
  AES-CBC 1424 B   24.0 MB/s, 30.1 us   27.6 MB/s, 22.8 us
  AES-CBC 4096 B   34.7 MB/s, 38.0 us   37.3 MB/s, 29.4 us
  SHA-256 1424 B   36.3 MB/s, 24.3 us   41.1 MB/s, 19.9 us
  SHA-256 4096 B   56.8 MB/s, 27.7 us   61.4 MB/s, 22.1 us

Tomas
