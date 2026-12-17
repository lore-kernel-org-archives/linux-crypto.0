Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=135.181.196.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525565;
	b=4qWvP5TXL66dEJR3yu83KslkT4z+EEe3V9bseS3gH5zpW2l5tp0epY20HIHg1Ftmqctk
	 Kh7dkn3qSCTNLqO90unaC5RU0X2VrLKdhGtAvCYU62x586ArCQKDjxdatYA2wcUxFGTyr
	 fTxpJqj5E/3nviL7bg15C0A/lUMCCxkzTCNPt2dD583CmLjDbQCXLUuhuahtW72UKovUR
	 MhXQG1d5Xpjbsyr9lsMwwtiMVE0exw6LxhX04PsdZjF6EmlikmGiPfSUenOOD4zs7+iCP
	 WpNoZQfr9pOUa9LWU8SFhHcWNOZrG3l6rjR+T5jVATatsKKzLBmA/SYIy+s5nP5riJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525565;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Op4j1Q+DRVhKvYCpXW9q35valNfBe87D9lwZsVy2F60=;
	b=fntaY5ONNKojSf9UHADNQaQPcFfXP8S75zKi2xc8USG2bNVTiCZZjXNWEETBdl4L64Ys
	 8DNoh53CVEZUsUhnyI4eF7/nUbdMkouFen2SxSqAvgM7ko1xsKpH0ZfJJzOn9LXl5iVqJ
	 4eZyLGaUj/+RZtWRcIaFjLif+sh/XTNi5lV5WI7MatwAX+Oo2U0E2UrihivHhGcUJBq8N
	 6IANhxdlp4QS6BnODU1HRjREASyvYe4S67if63X30T3/g7rkXHIf7KcpX3X0SIDLqwJr/
	 yljg6CsYmUahP3V/oIzSQKoKpBbpbtnQO481jo9vWYZqqTMTqhV255+III/7DpYaoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=puri.sm;
	spf=pass smtp.mailfrom=puri.sm;
	dkim=pass header.d=puri.sm header.i=@puri.sm header.a=rsa-sha256 header.s=smtp2 header.b=iiKkh3DA;
	arc=none smtp.remote-ip=135.181.196.210
Received: from ms.puri.sm (ms.puri.sm [135.181.196.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91F6606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 16:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=puri.sm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=puri.sm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=puri.sm header.i=@puri.sm header.a=rsa-sha256 header.s=smtp2 header.b=iiKkh3DA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=puri.sm; s=smtp2;
	t=1797525557; bh=Gxj3TOpQPeDLe/Idflxtadfmtp99FnZ/Elogg/kAPOk=;
	h=From:To:Cc:Subject:Date;
	b=iiKkh3DABRFK1WdI8oybCSZrv/7IG5uPJnlGgyo5YG8eaSGBA9jezT3BOfAIxoNuI
	 iyPlN6MnOLmRDJM9vEq7wQ4WxbxI1yN4OFObuo70Irhdnfjnom2YbeLvWbslIhcOJR
	 BmfJTEhGVQbu2UvKPbB86oDN/B4SSv5PnLtHNGJshVX8R/+MRRBDl9gOZ1vwk02nqA
	 0wTXm67AXw9upZFbWzYVODgh5EhrXzPP8n7jv6XJQLebVKa/nIIkXIZBLTPO0g8iuD
	 9UhW2u4jOdCMffx2+ONMWS5VGt9lfGuIIn+Sd/jq+Ov9s8+mihxBbHG0YkUtW//Z88
	 8ozv7HLVhvfzg==
Received: from pliszka.localnet (83.24.13.117.ipv4.supernova.orange.pl [83.24.13.117])
	by ms.puri.sm (Postfix) with ESMTPSA id DBD8F1FDA4;
	Thu, 17 Dec 2026 08:39:16 -0800 (PST)
From: Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>
To: linux-crypto@vger.kernel.org,
 Horia =?UTF-8?B?R2VhbnTEgw==?= <horia.geanta@nxp.com>,
 Pankaj Gupta <pankaj.gupta@nxp.com>, Sahil Malhotra <sahil.malhotra@nxp.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>
Cc: Purism Kernel Team <kernel@puri.sm>, Jarrah Gosbell <kernel@undef.tools>
Subject:
 [BUG] caam: "sign test failed: invalid output" on loading X.509 certificates
Date: Thu, 17 Dec 2026 17:39:04 +0100
Message-ID: <fnKOCC34RxiZFHyXplzCKg@puri.sm>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hello,

As of Linux 7.3.9, it seems like caam on imx8mq is fairly broken. Enabling 
CONFIG_CRYPTO_SELFTESTS makes dmesg scream about several failures, and various 
features like module signature verification can end up not working properly 
afterwards.

Fortunately, most of the issues are already fixed in cryptodev-2.6's master 
branch. For anyone interested, these three commits in particular make the 
actual difference:

277d9ab1a457 ("crypto: caam - Fix wrong unmap operations")
69d1a4c1ff1d ("crypto: caam - Use bounce buffer for unaligned RSA destination 
buffers")
fca4d41f5686 ("crypto: algapi - add REQ_VIRT to shash/scomp type check")

However, one issue still remains unsolved, and I haven't found any patch on 
the mailing list that would fix it yet:

[   37.760471] cfg80211: Loading compiled-in X.509 certificates for regulatory 
database
[   37.765028] 07: operation
[   37.766312] sec4_sg_ptr@: 00000000f6a77a17: 00000000 4292ba00 00000001 
00000000  .......B........
[   37.766332] sec4_sg_ptr@: 0000000093959d00: 00000000 431890d8 000000ff 
00000000  .......C........
[   37.766343] caampkc sec4_sg@463: 00000000f6a77a17: 00000000 4292ba00 
00000001 00000000  .......B........
[   37.766351] caampkc sec4_sg@463: 0000000093959d00: 00000000 431890d8 
400000ff 00000000  .......C...@....
[   37.766358] caampkc sec4_sg@463: 00000000e5767916: 00000000 00000000 
00000000 00000000  ................
[   37.766366] caampkc sec4_sg@463: 00000000e18e54bd: 00000000 00000000 
00000000 00000000  ................
[   37.766376] 12: operation
[   37.801152] alg: sig: sign test failed: invalid output
[   37.801239] 00000000: 68 e4 b7 d5 2e 12 d4 9b ca a5 a7 fc 50 2f d2 f6
[   37.801356] 00000010: 6b 01 58 1e b7 72 2c 0f 66 a4 c9 1e b9 49 21 a7
[   37.801480] 00000020: 53 62 26 6d bb 69 62 a2 7e 3b 8d 80 6f 2d 21 9d
[   37.801581] 00000030: cd 6f 92 e5 a9 03 e4 b3 b0 fc e7 4f ec a7 23 5c
[   37.801636] 00000040: 1d dc 08 13 c3 2e 8b d9 fa ab e0 6f 2b a0 9d 2b
[   37.801736] 00000050: 32 47 d5 ad ec 65 5a ce b3 13 35 95 37 0e f1 b0
[   37.801792] 00000060: c3 8e 22 0d c9 a2 b3 31 58 ea 74 18 18 d2 9f 7e
[   37.801889] 00000070: 04 fe 3b f1 5e 40 6c 39 3f 38 a2 71 58 fa da 1a
[   37.802002] 00000080: ed 02 70 7c 9e 72 93 a3 66 25 f2 35 e9 82 00 49
[   37.802060] 00000090: 8e 09 b9 f0 52 76 b2 9e b4 06 b0 60 f2 15 a1 78
[   37.804050] 000000a0: 74 3c 9b 87 17 f6 e8 ff ca fe 41 ed 73 c8 28 70
[   37.804125] 000000b0: 33 cc a2 de d6 04 7a b5 85 81 a3 46 16 46 66 af
[   37.804226] 000000c0: 26 84 bc 9e 70 68 7c b3 68 44 73 4c c2 a4 70 45
[   37.804283] 000000d0: a5 af a3 b3 9c cb b5 c8 bf 7d 8a 17 97 f6 33 0c
[   37.804385] 000000e0: 94 cc d3 fd ee e7 ba 8b dc 6f c7 3b 3b 67 14 ae
[   37.804485] 000000f0: 6a 00 33 90 df c5 f9 a2 6c b8 93 f7 cf 6b 0d 0d
[   37.804544] alg: sig: test 1 failed for pkcs1(rsa-caam,sha256): err -22
[   37.804656] alg: self-tests for pkcs1(rsa,sha256) using pkcs1(rsa-
caam,sha256) failed (rc=-22)
[   37.804663] ------------[ cut here ]------------
[   37.804813] alg: self-tests for pkcs1(rsa,sha256) using pkcs1(rsa-
caam,sha256) failed (rc=-22)
[   37.804881] WARNING: crypto/testmgr.c:5571 at alg_test+0x4ec/0x5f8, CPU#0: 
cryptomgr_test/790
[   37.956625] Modules linked in: cfg80211(+) rfkill libcomposite 
ledtrig_timer fuse zram lz4hc_compress lz4_compress ip_tables x_tables autofs4 
mtdblock mtd_blkdevs overlay uas usb_storage xhci_plat_hcd xhci_hcd aes_ce_blk 
ghash_ce edt_ft5x06 bq25890_charger clk_bd718x7 ofpart tps6598x spi_nor mtd 
dwc3 ulpi udc_core roles snvs_pwrkey usbcore phy_fsl_imx8mq_usb usb_common 
typec cdns_mhdp_imx imx_dcss cdns_mhdp_drmcore xcbc
[   37.994201] CPU: 0 UID: 0 PID: 790 Comm: cryptomgr_test Not tainted 7.4-
librem5 #53 PREEMPT(full) 
[   38.003271] Hardware name: Purism Librem 5r4 (DT)
[   38.008036] pstate: 60000005 (nZCv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[   38.015104] pc : alg_test+0x4ec/0x5f8
[   38.018836] lr : alg_test+0x4ec/0x5f8
[   38.022562] sp : ffff8000823a3d50
[   38.025933] x29: ffff8000823a3d50 x28: 000000000000009c x27: 0000000000000007
[   38.033141] x26: 0000000000000000 x25: ffffa800567b5318 x24: 000000000000009c
[   38.040387] x23: 0000000000000807 x22: ffff000003189480 x21: ffff000003189400
[   38.047590] x20: 0000000000000096 x19: 000000000000009b x18: 00000000fffffffe
[   38.054834] x17: 35326168732c6d61 x16: 61632d6173722831 x15: ffff8000823a3950
[   38.062080] x14: 0000000000000000 x13: ffffa80057d2b08f x12: 0000000000c17498
[   38.069287] x11: ffffa80057b011e0 x10: ffffa80057a51000 x9 : ffffa80055759ee0
[   38.076532] x8 : ffffa80057a511e0 x7 : 0000000000c15499 x6 : ffffa80057b011e0
[   38.083777] x5 : ffffa80057a50fa8 x4 : 0000000000000000 x3 : 0000000000000027
[   38.090982] x2 : 0000000000000000 x1 : 0000000000000000 x0 : ffff000002e12000
[   38.106671] Call trace:
[   38.109181]  alg_test+0x4ec/0x5f8 (P)
[   38.112912]  cryptomgr_test+0x2c/0x50
[   38.116644]  kthread+0x130/0x150
[   38.119980]  ret_from_fork+0x10/0x20
[   38.123622] ---[ end trace 0000000000000000 ]---
[   38.128536] Problem loading in-kernel X.509 certificate (-ELIBBAD)
[   38.128723] Problem loading in-kernel X.509 certificate (-ELIBBAD)
[   38.128845] Problem loading in-kernel X.509 certificate (-ELIBBAD)
[   38.128924] Problem loading in-kernel X.509 certificate (-ELIBBAD)
[   38.183728] cfg80211: loaded regulatory.db is malformed or signature is 
missing/invalid

In case that's relevant, this build uses Debian's config for its certificates. 

Thanks in advance for taking a look,
Sebastian


