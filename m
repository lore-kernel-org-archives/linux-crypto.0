Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739477;
	b=vnZIUnofGHHvy7wff4RCn5Jv2JKDKWa4Ih+zxAFRJDIRX6+87D1/qCW4OohoBWdLdE/h
	 GMAQxKS4RHy87awUVqvfLyHxnuWZrleOIS8bjjW9PAfosCss3/FHsJ9KL5SkmAcQVs6el
	 OnfpptBUBqGB4nA5qHbPSuGhxQwmAFUr1zy7mdNZreDREGGnVhHtYep+ezrMryCPO8mBZ
	 jaAsR5GfAhAFc+yAyJ4JRsaqZP6hruKoqeOOla4v8ZhnPT0n0jiPgHoRR/N8X3M4giqDg
	 +GuZMvkBazhQgR3qI1EC8VQxElDNeywqAGY5nv+v0MhBhJQ2uhZrW8dFqPD37T7NzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739477;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XnBK/k8mziFmgaChwnRMygRk2L3JzHcJ1liI8CBRE80=;
	b=bkzES3AZCaJhu5lMu3Fs1LCc94WRej33DgiGp2mzGF9p/12O+PRaFTm0RqokhdSF0TIb
	 PGsj7wZCp3yT0fWHsqySuYbJ+abY5Cj4cBH2cdkGRwvTN4dhx8/fElM7+Vgby/yevIAQK
	 nRjhXx0C36kYczoCKsVfeHF3IyzU0LUXWQoQIk1lptwkPUM0k6Goj2+Fz5d9jPSxdhBG9
	 wmfVavl8JveeUynn1mCI9fk0+ZRAK1q38kvz9RF2M4eGf4tHskQT2BBrBiCwu5Uyr2LsH
	 9BihM85CX645RjVpQjG5FoNOuyeqeBV+HEe8Gkqi3rXUyzhoBbvMx6kUlCJHiZqLIkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Mjn0PrXx;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9664C606A6A2;
	Tue,  8 Dec 2026 14:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9664C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Mjn0PrXx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=XnBK/k8mziFmgaChwnRMygRk2L3JzHcJ1liI8CBRE80=;
	b=Mjn0PrXx4o1tpZ3qNBYTM+oK/OJzX5rRhd3seucI7CWXeFJIKQf6sQOk8rcMqYz7dPY30ZnlL
	mI1g+oa1SMUPMtKDZTomX9b/dTVi3Bo5rwROGPK3QxeatU8TJ+n/h9tQTn/fxaZ6nzK4sE0Qgb0
	NNq7e9k3ZPeheGRM2Zws2uU=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jkLcM3L8Tz1K9B2;
	Tue,  8 Dec 2026 22:16:19 +0800 (CST)
Received: from whupemk200001.china.huawei.com (unknown [7.152.184.93])
	by mail.maildlp.com (Postfix) with ESMTPS id E53164057A;
	Tue,  8 Dec 2026 22:17:46 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 whupemk200001.china.huawei.com (7.152.184.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Tue, 8 Dec 2026 22:17:45 +0800
From: Chenghai Huang <huangchenghai2@huawei.com>
To: <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <linux-kernel@vger.kernel.org>, <linux-crypto@vger.kernel.org>,
	<liulongfang@huawei.com>, <qianweili@huawei.com>, <wangzhou1@hisilicon.com>,
	<linwenkai6@hisilicon.com>, <jmhautbois@baylibre.com>,
	<huangchenghai2@huawei.com>
Subject: [PATCH v2 0/6] crypto: engine - add acomp support and adapt Hisilicon HPRE and ZIP drivers
Date: Tue, 8 Dec 2026 22:16:38 +0800
Message-ID: <20261208141644.433987-1-huangchenghai2@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk200001.china.huawei.com (7.152.184.93)

This series adds asynchronous compression (acomp) support to the crypto
engine framework, then converts the Hisilicon HPRE and ZIP drivers to
use it instead of their hand-rolled backlog / queue-retry mechanisms.

Patch 1 fixes the retry pump loop in the engine core: it skips the
idle check that clears engine->busy and rechecks engine->running, so
after the queue drains a later request can be enqueued without a pump
and stall the engine, and crypto_engine_stop() can spin on the stale
busy flag up to -EBUSY.

Patch 2 fixes a kerneldoc typo in the @calg descriptions of struct
acomp_alg and struct scomp_alg ("Cmonn" -> "Common").

Patch 3 adds struct acomp_engine_alg with transfer/finalize helpers and
a register/unregister interface, mirroring the existing akcipher and
kpp support. struct acomp_alg moves to <crypto/acompress.h> so that
engine.h can embed it. CRYPTO_ENGINE now selects CRYPTO_ACOMP2, and the
new transfer helper is documented.

Patch 4 factors the alg-registration capability check out into
hisi_qm_supports_hw_algs() and uses it in hisi_qm_sort_devices() to
skip devices that will not register hardware algs, so a kernel tfm
only gets a QP from a device that can serve it.

Patch 5 gives each HPRE QP (DH/RSA/ECDH) its own crypto engine.
MAY_BACKLOG requests are routed through the engine, which provides the
backlog queue and retries on -ENOSPC; other requests are sent directly
with bounded retries, and in-flight requests are cleaned up by the
completion callback.

Patch 6 gives ZIP a per-device engine pool, with each QP context
borrowing an engine by its QP id so compression and decompression
queue independently. Requests are sent to the hardware when it has
room; on a full queue they are parked in the engine queue and retried,
with the DMA mappings kept across retries.

Changes in v2:
- Add the QM capability filter (patch 4).
- HPRE/ZIP: address the static-analysis reports on engine lifetime:
  allocate engines before publishing the device, free them after
  hisi_qm_uninit(), and skip allocation when the hardware algs are not
  registered.  ZIP also reserves sq_depth/64 req_ids for the engine
  queue head.
- Add the kerneldoc typo fix.

Chenghai Huang (5):
  crypto: engine - clear busy and recheck running in the retry pump loop
  crypto: acomp - fix a typo in the acomp and scomp kerneldoc
  crypto: engine - add acomp support
  crypto: hisilicon - skip devices without hardware algs in QP allocation
  crypto: hisilicon/zip - adapt to use crypto engine

Weili Qian (1):
  crypto: hisilicon/hpre - use crypto engine framework

 Documentation/crypto/crypto_engine.rst      |   4 +
 crypto/Kconfig                              |   1 +
 crypto/crypto_engine.c                      |  46 ++-
 drivers/crypto/hisilicon/Kconfig            |   2 +
 drivers/crypto/hisilicon/hpre/hpre.h        |   5 +
 drivers/crypto/hisilicon/hpre/hpre_crypto.c | 367 ++++++++++++++------
 drivers/crypto/hisilicon/hpre/hpre_main.c   |  24 +-
 drivers/crypto/hisilicon/qm.c               |   7 +-
 drivers/crypto/hisilicon/zip/zip.h          |   8 +
 drivers/crypto/hisilicon/zip/zip_crypto.c   | 356 ++++++++++++-------
 drivers/crypto/hisilicon/zip/zip_main.c     |  34 +-
 include/crypto/acompress.h                  |  33 ++
 include/crypto/engine.h                     |  13 +
 include/crypto/internal/acompress.h         |  33 --
 include/crypto/internal/scompress.h         |   2 +-
 include/linux/hisi_acc_qm.h                 |   5 +
 16 files changed, 662 insertions(+), 278 deletions(-)

-- 
2.43.0
