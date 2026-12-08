Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739481;
	b=fqVL/WFVEhgQos7RD+nzpdvHs+EQ6nH6l9Axq/LlQQoK4K234sOJGXz49h8AXqfX6el5
	 D143NMT4O3gs01TnBjyMEHardz079lGuJhorclZJdRe4WHIuA8FaTdf2AWLtGEBUUyx/p
	 d1tHVA9ofN+wredTbmP/eeF+2Rj6uOIDQG5dOVV0E5mw6ZAI1A3v8i3qS3P2hCft7aw4q
	 /AS3klVwvrjUY8i3ZXHyaliza4e1vXWNGxkks270x0pLFqOQj4+GuEaLP6n6J7XeFYwFk
	 Y7E4WTGzXtvy7YKJiYIQU7VxE0arqBHAf0XLYnh0nvsFGRLR1pjEsFirgSr98c7fIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739481;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mY6pg9u6UjAxleBMuXrsKrxE68ZWtydcuwcD/LA40Xg=;
	b=mTTo4oB/juVxDmZ/Sc6WCxoM5ucbnau+L/TkKTC45I4tGspYxaZSHoltYZlzb85sv4id
	 GtcClNOZ0qV8um7J3+1E4j8FtNYmkCOqwvM88UBumtzgBI7DarFCWlf13BMzrrxaAZmlf
	 d77DCpjcCcaOei1jNpNJgj8dDdm4+4LRYdA8UcKzcl/q0qyDz5Wpqbdk7CkZ1u14mOuQs
	 yTowOe9/ZU8OI+VFPwo6N0wTpnHf6Gh/CX6PO9hr/gfEtsV6YR5AHGPAxSLRfppEYYADN
	 Wbx2L7+ugty9lha1ajwTRC/PlealEnaCW6I7RBt/6fpYoWVf/hOSAinNd+9OmldD7sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gDWZRWTd;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B6460A2630;
	Tue,  8 Dec 2026 14:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B6460A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gDWZRWTd
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mY6pg9u6UjAxleBMuXrsKrxE68ZWtydcuwcD/LA40Xg=;
	b=gDWZRWTd3v96A0zTMw9dDJzlnF5JJdVFQ1kqaNVX1ANbrc/Xa1zO9a/cuyCBrC2jw1zb3BhhJ
	BbEXIKqdmEoFVvL2hyOTwg3qBxzBPZThWdLwrMz9UvP8bjx4jY2mTvBo1+yRNFhVylVjDlusJ+V
	x01cRVAx2c0siXsT44RGsDI=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jkLdK123dznTvf;
	Tue,  8 Dec 2026 22:17:09 +0800 (CST)
Received: from whupemk200001.china.huawei.com (unknown [7.152.184.93])
	by mail.maildlp.com (Postfix) with ESMTPS id 789D940586;
	Tue,  8 Dec 2026 22:17:50 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 whupemk200001.china.huawei.com (7.152.184.93) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Tue, 8 Dec 2026 22:17:49 +0800
From: Chenghai Huang <huangchenghai2@huawei.com>
To: <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <linux-kernel@vger.kernel.org>, <linux-crypto@vger.kernel.org>,
	<liulongfang@huawei.com>, <qianweili@huawei.com>, <wangzhou1@hisilicon.com>,
	<linwenkai6@hisilicon.com>, <jmhautbois@baylibre.com>,
	<huangchenghai2@huawei.com>
Subject: [PATCH v2 4/6] crypto: hisilicon - skip devices without hardware algs in QP allocation
Date: Tue, 8 Dec 2026 22:16:42 +0800
Message-ID: <20261208141644.433987-5-huangchenghai2@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208141644.433987-1-huangchenghai2@huawei.com>
References: <20261208141644.433987-1-huangchenghai2@huawei.com>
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

hisi_qm_alg_register() and hisi_qm_alg_unregister() open-code the same
condition deciding whether the hardware crypto algs of a device should
be registered. Factor it out into hisi_qm_supports_hw_algs().

hisi_qm_alloc_qps_node() then walks the global device list without a
capability check. A QM_HW_V2 device in uacce SVA mode registers no
kernel hardware algs, yet stays in the list; on a host where it
coexists with a usable device, a tfm can be handed a QP of the
SVA-only device, which cannot serve the request.

Use hisi_qm_supports_hw_algs() in hisi_qm_sort_devices() to skip such
devices, so a kernel tfm only gets a QP from a device that can serve
it.

Fixes: 0dbcf1a24e68 ("crypto: hisilicon/qm - fix the process of VF's list adding")
Cc: stable@vger.kernel.org
Signed-off-by: Chenghai Huang <huangchenghai2@huawei.com>
---
 drivers/crypto/hisilicon/qm.c | 7 +++++--
 include/linux/hisi_acc_qm.h   | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/hisilicon/qm.c b/drivers/crypto/hisilicon/qm.c
index 7d13476451e36..570ad9c6f99b5 100644
--- a/drivers/crypto/hisilicon/qm.c
+++ b/drivers/crypto/hisilicon/qm.c
@@ -3839,6 +3839,9 @@ static int hisi_qm_sort_devices(int node, struct list_head *head,
 	LIST_HEAD(full_list);
 
 	list_for_each_entry(qm, &qm_list->list, list) {
+		if (!hisi_qm_supports_hw_algs(qm))
+			continue;
+
 		dev = &qm->pdev->dev;
 
 		dev_node = dev_to_node(dev);
@@ -5473,7 +5476,7 @@ int hisi_qm_alg_register(struct hisi_qm *qm, struct hisi_qm_list *qm_list, int g
 {
 	struct device *dev = &qm->pdev->dev;
 
-	if (qm->ver <= QM_HW_V2 && qm->use_sva) {
+	if (!hisi_qm_supports_hw_algs(qm)) {
 		dev_info(dev, "HW V2 not both use uacce sva mode and hardware crypto algs.\n");
 		return 0;
 	}
@@ -5497,7 +5500,7 @@ EXPORT_SYMBOL_GPL(hisi_qm_alg_register);
  */
 void hisi_qm_alg_unregister(struct hisi_qm *qm, struct hisi_qm_list *qm_list, int guard)
 {
-	if (qm->ver <= QM_HW_V2 && qm->use_sva)
+	if (!hisi_qm_supports_hw_algs(qm))
 		return;
 
 	if (qm->qp_num < guard)
diff --git a/include/linux/hisi_acc_qm.h b/include/linux/hisi_acc_qm.h
index f2885d60b468b..0d31ed970d2bb 100644
--- a/include/linux/hisi_acc_qm.h
+++ b/include/linux/hisi_acc_qm.h
@@ -564,6 +564,11 @@ static inline void hisi_qm_del_list(struct hisi_qm *qm, struct hisi_qm_list *qm_
 	mutex_unlock(&qm_list->lock);
 }
 
+static inline bool hisi_qm_supports_hw_algs(struct hisi_qm *qm)
+{
+	return !(qm->ver <= QM_HW_V2 && qm->use_sva);
+}
+
 int hisi_qm_register_uacce(struct hisi_qm *qm);
 int hisi_qm_q_num_set(const char *val, const struct kernel_param *kp,
 		      unsigned int device);
-- 
2.43.0

